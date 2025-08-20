resource "aws_vpc" "vpc1" {
  cidr_block       = var.vpc-cidr
  instance_tenancy = "default"

  tags = {
    Name = "myvpc1"
  }
}

resource "aws_subnet" "public" {
  cidr_block = var.subnet-public-cidr
  vpc_id     = aws_vpc.vpc1.id
}

resource "aws_route_table" "Public-rt" {
  vpc_id = aws_vpc.vpc1.id

  route {
    cidr_block = "0.0.0.0/0"
    gateway_id = aws_internet_gateway.igw.id
  }
}

resource "aws_route_table_association" "associ-rt" {
  subnet_id      = aws_subnet.public.id
  route_table_id = aws_route_table.Public-rt.id
}


