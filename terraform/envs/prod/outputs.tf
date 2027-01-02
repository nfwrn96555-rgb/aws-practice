output "vpc_id" {
  value = module.network.vpc_id
}

output "subnet_ids" {
  value = module.network.subnet_ids
}

# 決済代行に登録する固定 IP（NF-NW-01・Q-06）
output "nat_public_ips" {
  value = module.network.nat_public_ips
}
