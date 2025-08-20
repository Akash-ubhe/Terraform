# resource "aws_vpc" "project" {
#   cidr_block = "192.168.0.0/16"
#   instance_tenancy = "default"
# tags = {
#   name = "project_vpc"
# }
# }
#
# resource "aws_subnet" "project_subnet_pub" {
#   vpc_id = aws_vpc.project.id
#   cidr_block = "192.168.1.0/24"
#
#   tags = {
#     name = "public"
#   }
# }
#
# resource "aws_subnet" "project_subnet_priv" {
#   vpc_id = aws_vpc.project.id
#   cidr_block = "192.168.2.0/24"
#
#   tags = {
#     name = "private"
#   }
# }
#
#
# resource "aws_internet_gateway" "projcet-ig" {
#   vpc_id = aws_vpc.project.id
#   tags = {
#     name = "project_ig"
#   }
# }
#
# resource "aws_route_table" "Projcet_rt" {
#   vpc_id         = aws_vpc.project.id
#   route {
# cidr_block = "0.0.0.0/0"
#     gateway_id = aws_internet_gateway.projcet_ig.id
#       }
#   tags = {
#     name = "project_rt"
#   }
# }
#
# resource "aws_security_group" "project_sg" {
#   vpc_id = aws_vpc.project.id
#   name = "project_sg"
#   description = "Allow SSH and HTTP traffic"
#   }
# resource "aws_vpc_security_group_egress_rule" "egress" {
#   from_port = "80"
#   ip_protocol       ="tcp"
#   to_port =  "80"
#   security_group_id = aws_security_group.project_sg.id
#   cidr_ipv4 = aws_vpc.project.cidr_block
#   }
#
# resource "aws_vpc_security_group_ingress_rule" "ingres" {
#   from_port = "80"
#   ip_protocol       = "tcp"
#   to_port = "80"
#   security_group_id = aws_security_group.project_sg.id
#   cidr_ipv4 = "0.0.0.0/0"
# }
#
#
# resource "aws_instance" "app" {
#   ami           = "ami-08a6efd148b1f7504"
#   instance_type = "t3.micro"
#   key_name      = "MYkey1"
#   # subnet_id = aws_subnet.project_subnet_priv.id
#   subnet_id = aws_subnet.project_subnet_pub.id
#   security_groups = aws_security_group.project_sg.id
# }
#
#
