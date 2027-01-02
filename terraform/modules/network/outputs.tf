output "vpc_id" {
  value = aws_vpc.this.id
}

output "subnet_ids" {
  value = { for k, s in aws_subnet.this : k => s.id }
}

output "nat_public_ips" {
  value = { for k, e in aws_eip.nat : k => e.public_ip }
}
