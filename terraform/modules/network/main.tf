locals {
  public_subnets = { for k, v in var.subnets : k => v if v.tier == "public" }
  app_subnets    = { for k, v in var.subnets : k => v if v.tier == "app" }
  db_subnets     = { for k, v in var.subnets : k => v if v.tier == "db" }

  # NAT ゲートウェイを作る場合だけ中身が入る
  nat_subnets = { for k, v in local.public_subnets : k => v if var.enable_nat_gateway }

  # AZ → その AZ のパブリックサブネット名（アプリから同じ AZ の NAT に向けるため）
  public_key_by_az = { for k, v in local.public_subnets : v.az => k }
}

data "aws_region" "current" {}

# ---------- VPC・インターネットゲートウェイ ----------
resource "aws_vpc" "this" {
  cidr_block           = var.vpc_cidr
  enable_dns_support   = true
  enable_dns_hostnames = true

  tags = { Name = "${var.env}-vpc" }
}

resource "aws_internet_gateway" "this" {
  vpc_id = aws_vpc.this.id

  tags = { Name = "${var.env}-igw" }
}

# ---------- サブネット（for_each で6つ） ----------
resource "aws_subnet" "this" {
  for_each = var.subnets

  vpc_id                  = aws_vpc.this.id
  availability_zone       = each.value.az
  cidr_block              = each.value.cidr
  map_public_ip_on_launch = false

  tags = {
    Name = each.key
    Tier = each.value.tier
  }
}

# ---------- NAT ゲートウェイ（AZ ごと） ----------
# 決済代行に登録する IP なので、NAT と別に確保して削除できないようにする（NF-NW-01・Q-06）
resource "aws_eip" "nat" {
  for_each = local.nat_subnets

  domain = "vpc"

  tags = { Name = replace(each.key, "public", "nat-eip") }

  lifecycle {
    prevent_destroy = true
  }
}

resource "aws_nat_gateway" "this" {
  for_each = local.nat_subnets

  allocation_id = aws_eip.nat[each.key].id
  subnet_id     = aws_subnet.this[each.key].id

  tags = { Name = replace(each.key, "public", "nat") }

  depends_on = [aws_internet_gateway.this]
}

# ---------- ルートテーブル：パブリック ----------
resource "aws_route_table" "public" {
  vpc_id = aws_vpc.this.id

  tags = { Name = "${var.env}-rt-public" }
}

resource "aws_route" "public_internet" {
  route_table_id         = aws_route_table.public.id
  destination_cidr_block = "0.0.0.0/0"
  gateway_id             = aws_internet_gateway.this.id
}

resource "aws_route_table_association" "public" {
  for_each = local.public_subnets

  subnet_id      = aws_subnet.this[each.key].id
  route_table_id = aws_route_table.public.id
}

# ---------- ルートテーブル：アプリ（AZ ごと） ----------
resource "aws_route_table" "app" {
  for_each = local.app_subnets

  vpc_id = aws_vpc.this.id

  tags = { Name = replace(each.key, "app", "rt-app") }
}

resource "aws_route" "app_nat" {
  for_each = { for k, v in local.app_subnets : k => v if var.enable_nat_gateway }

  route_table_id         = aws_route_table.app[each.key].id
  destination_cidr_block = "0.0.0.0/0"
  nat_gateway_id         = aws_nat_gateway.this[local.public_key_by_az[each.value.az]].id
}

resource "aws_route_table_association" "app" {
  for_each = local.app_subnets

  subnet_id      = aws_subnet.this[each.key].id
  route_table_id = aws_route_table.app[each.key].id
}

# ---------- ルートテーブル：DB（VPC 内のみ） ----------
resource "aws_route_table" "db" {
  vpc_id = aws_vpc.this.id

  tags = { Name = "${var.env}-rt-db" }
}

resource "aws_route_table_association" "db" {
  for_each = local.db_subnets

  subnet_id      = aws_subnet.this[each.key].id
  route_table_id = aws_route_table.db.id
}

# ---------- S3 のゲートウェイ型 VPC エンドポイント ----------
resource "aws_vpc_endpoint" "s3" {
  vpc_id            = aws_vpc.this.id
  service_name      = "com.amazonaws.${data.aws_region.current.region}.s3"
  vpc_endpoint_type = "Gateway"
  route_table_ids   = [for rt in aws_route_table.app : rt.id]

  tags = { Name = "${var.env}-vpce-s3" }
}
