resource "aws_subnet" "public-sub" {
  count             = 2
  vpc_id            = aws_vpc.sherouk_vpc.id
  cidr_block        = var.sub_pub_cidr_list[count.index]
  availability_zone = var.pub_azs[count.index]
   tags = {
    Name = "public-subnet${count.index + 1}"
  }
}

resource "aws_subnet" "private-sub" {
  count             = 2
  vpc_id            = aws_vpc.sherouk_vpc.id
  cidr_block        = var.sub_priv_cidr_list[count.index]
  availability_zone = var.priv_azs[count.index]
   tags = {
    Name = "private-subnet${count.index + 1}"
  }
}











# resource "aws_subnet" "sh-public_subnet1" {
#   vpc_id     = aws_vpc.sherouk_vpc.id
#   cidr_block = var.pub_cidr_block1

#   tags = {
#     Name = "public-${var.env}-subnet1"
#   }
# }


# resource "aws_subnet" "sh-public_subnet2" {
#   vpc_id     = aws_vpc.sherouk_vpc.id
#   cidr_block = var.pub_cidr_block2

#   tags = {
#     Name = "public-subnet2"
#   }
# }

# resource "aws_subnet" "sh-private_subnet1" {
#   vpc_id     = aws_vpc.sherouk_vpc.id
#   cidr_block = var.priv_cidr_block1

#   tags = {
#     Name = "private-${var.env}-subnet1"
#   }
# }

# resource "aws_subnet" "sh-private_subnet2" {
#   vpc_id     = aws_vpc.sherouk_vpc.id
#   cidr_block = var.priv_cidr_block2

#   tags = {
#     Name = "private-subnet2"
#   }
# }
 