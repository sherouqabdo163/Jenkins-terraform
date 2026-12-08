resource "aws_internet_gateway" "sh_internet_gateway" {
  vpc_id = aws_vpc.sherouk_vpc.id

  # tags = {
  #   Name = "sherouk-${var.env}-internet-gateway"
  # }

   tags = {
    Name = "sherouk--internet-gateway"
  }
}
