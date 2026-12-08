resource "aws_nat_gateway" "sh_nat_gateway" {
  allocation_id = aws_eip.nat_eip.id
  subnet_id     = aws_subnet.public-sub[0].id

  # tags = {
  #   Name = "sh-${var.env}-nat-gateway"
  # }

 tags = {
    Name = "sh-nat-gateway"
  }
  # To ensure proper ordering, it is recommended to add an explicit dependency
  # on the Internet Gateway for the VPC.
  depends_on = [aws_internet_gateway.sh_internet_gateway]
}
