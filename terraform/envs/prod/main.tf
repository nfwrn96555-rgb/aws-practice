terraform {
  required_version = ">= 1.11.0"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.0"
    }
  }
}

provider "aws" {
  region = var.region

  # すべてのリソースに共通タグを付ける
  default_tags {
    tags = {
      Project = var.project
      Env     = var.env
    }
  }
}

module "network" {
  source = "../../modules/network"

  env                = var.env
  vpc_cidr           = var.vpc_cidr
  subnets            = var.subnets
  enable_nat_gateway = var.enable_nat_gateway
}
