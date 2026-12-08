
output "vpc_id" {
  value = aws_vpc.sherouk_vpc.id
}

output "public_subnet_ids" {
  value = aws_subnet.public-sub[*].id
}

output "private_subnet_ids" {
  value = aws_subnet.private-sub[*].id
}
