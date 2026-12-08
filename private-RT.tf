resource "aws_route_table" "private_rt" {

  vpc_id = aws_vpc.sherouk_vpc.id

  tags = {
    Name = "private-route-table"
  }
  route {
    cidr_block     = "0.0.0.0/0"
    nat_gateway_id = aws_nat_gateway.sh_nat_gateway.id
}
}


resource "aws_route_table_association" "private_association" {

  count = 2

  subnet_id = aws_subnet.private-sub[count.index].id

  route_table_id = aws_route_table.private_rt.id
}
# resource "aws_route_table" "sh-private_route_table" {
#   vpc_id = aws_vpc.sherouk_vpc.id

#   route {
#     cidr_block     = "0.0.0.0/0"
#     nat_gateway_id = aws_nat_gateway.sh_nat_gateway.id
#   }
#   tags = {
#     Name = "sh-private-route-table"
#   }
# }

# resource "aws_route_table_association" "sh-private_subnet1_association" {
#   subnet_id      = aws_subnet.sh-private_subnet1.id
#   route_table_id = aws_route_table.sh-private_route_table.id
# }

# resource "aws_route_table_association" "sh-private_subnet2_association" {
#   subnet_id      = aws_subnet.sh-private_subnet2.id
#   route_table_id = aws_route_table.sh-private_route_table.id
# }
