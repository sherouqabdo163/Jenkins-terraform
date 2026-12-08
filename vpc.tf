resource "aws_vpc" "sherouk_vpc" {
  cidr_block = var.cidr_block

  # tags = {
  #   Name = "sh-vpc${var.env}"
  # }

   tags = {
    Name = "sh-vpc"
  }
}
