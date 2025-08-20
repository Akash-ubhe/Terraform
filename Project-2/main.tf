resource "aws_vpc" "new-vpc" {
  cidr_block       = var.vpc-cidr
  instance_tenancy = "default"

  tags = {
    name = "new-vpc"
  }
}

resource "aws_subnet" "public-subnet" {
  vpc_id     = aws_vpc.new-vpc.id
  cidr_block = var.subnet-public-cidr

  tags = {
    name = "public-subnet"
  }
}

resource "aws_internet_gateway" "igw" {
  vpc_id = aws_vpc.new-vpc.id

  tags = {
    Name = "igw"
  }
}

resource "aws_route_table" "Public-rt" {
  vpc_id = aws_vpc.new-vpc.id

  route {
    cidr_block = "0.0.0.0/0"
    gateway_id = aws_internet_gateway.igw.id
  }
}

resource "aws_route_table_association" "association-rt" {
  subnet_id      = aws_subnet.public-subnet.id
  route_table_id = aws_route_table.Public-rt.id
}

resource "aws_security_group" "akash_sg" {
  name   = "akash_sg"
  vpc_id = aws_vpc.new-vpc.id
}

resource "aws_vpc_security_group_ingress_rule" "allow_http" {
  security_group_id = aws_security_group.akash_sg.id
  cidr_ipv4         = "0.0.0.0/0"
  from_port         = 80
  ip_protocol       = "tcp"
  to_port           = 80
}

resource "aws_vpc_security_group_ingress_rule" "allow_ssh" {
  security_group_id = aws_security_group.akash_sg.id
  cidr_ipv4         = "0.0.0.0/0"
  from_port         = 22
  ip_protocol       = "tcp"
  to_port           = 22
}

resource "aws_vpc_security_group_egress_rule" "allow_all" {
  ip_protocol       = "-1"
  security_group_id = aws_security_group.akash_sg.id
  cidr_ipv4         = "0.0.0.0/0"

}

resource "aws_instance" "app" {
  ami                         = "ami-08a6efd148b1f7504"
  instance_type               = "t2.micro"
  key_name                    = "new-key"
  subnet_id                   = aws_subnet.public-subnet.id
  vpc_security_group_ids      = [aws_security_group.akash_sg.id]
  associate_public_ip_address = true
  # availability_zone           = "us-east-1e"
  user_data = "${file("httpd.sh")}"
  tags = {
    Name = "myapp"
  }
}


