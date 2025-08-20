output "myapp-public-ip" {
  value = aws_instance.app.public_ip
}

output "vpc_id" {
  value = aws_vpc.vpc1.id
}

output "public_subnet_id" {
  value = aws_subnet.public.id
}

output "igw-id" {
  value = aws_internet_gateway.igw.id
}


output "sg_id" {
  value = aws_security_group.akash_sg.id
}
