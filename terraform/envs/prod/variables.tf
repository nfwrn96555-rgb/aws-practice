variable "region" {
  description = "リージョン"
  type        = string
}

variable "project" {
  description = "共通タグ Project の値"
  type        = string
}

variable "env" {
  description = "環境名。共通タグ Env の値と、リソース名の先頭に使う"
  type        = string
}

variable "vpc_cidr" {
  description = "VPC の CIDR（本社 10.0.0.0/16 と重ならないこと）"
  type        = string
}

variable "subnets" {
  description = "サブネット名をキーにした、AZ・CIDR・種別（public / app / db）"
  type = map(object({
    az   = string
    cidr = string
    tier = string
  }))
}

variable "enable_nat_gateway" {
  description = "NAT ゲートウェイを AZ ごとに作るか（任意ハンズオンでは false）"
  type        = bool
  default     = true
}
