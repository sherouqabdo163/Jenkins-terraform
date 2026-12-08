data "aws_ssm_parameter" "amazon_linux" {
  name = "/aws/service/ami-amazon-linux-latest/al2023-ami-kernel-default-x86_64"
}

resource "aws_instance" "ec2" {
  count         = 2
  ami = data.aws_ssm_parameter.amazon_linux.value 
  instance_type = "t3.micro"
  subnet_id     = aws_subnet.public-sub[count.index].id

  tags = {
    Name = "sh-public-ec2"
  }
}


resource "aws_instance" "private_ec2" {
  count         = 2
  ami = data.aws_ssm_parameter.amazon_linux.value 
  instance_type = "t3.micro"
  subnet_id     = aws_subnet.private-sub[count.index].id

  tags = {
    Name = "sh-private-ec2"
  }
}