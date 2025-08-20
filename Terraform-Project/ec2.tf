resource "aws_instance" "app" {
  ami                         = "ami-08a6efd148b1f7504"
  instance_type               = "t2.micro"
  key_name                    = "new-key"
  subnet_id                   = aws_subnet.public.id
  vpc_security_group_ids      = [aws_security_group.akash_sg.id]
  associate_public_ip_address = true
  # availability_zone           = "us-east-1e"

  tags = {
    Name = "myapp"
  }
}

