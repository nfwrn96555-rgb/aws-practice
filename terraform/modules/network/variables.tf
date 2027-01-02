variable "env" {
  description = "環境名（リソース名の先頭に使う）"
  type        = string
}

variable "vpc_cidr" {
  description = "VPC の CIDR"
  type        = string

  validation {
    condition     = can(cidrnetmask(var.vpc_cidr))
    error_message = "vpc_cidr は 172.16.0.0/16 のような CIDR で指定してください。"
  }
}

variable "subnets" {
  description = "サブネット名をキーにした、AZ・CIDR・種別"
  type = map(object({
    az   = string
    cidr = string
    tier = string
  }))

  validation {
    condition     = alltrue([for s in var.subnets : contains(["public", "app", "db"], s.tier)])
    error_message = "tier は public / app / db のどれかにしてください。"
  }
}

variable "enable_nat_gateway" {
  description = "NAT ゲートウェイを AZ ごとに作るか"
  type        = bool
  default     = true
}
