#  ------------- Create EC2 instances -----------------
resource "aws_instance" "instance" {
  count         = var.server_count
  ami           = var.ami_id
  instance_type = "t2.micro"
  
  subnet_id              = var.subnet_id
  associate_public_ip_address = true
  key_name               = var.key_name
  user_data              = file(var.user_data_path)

  tags = {
    Name = "${var.name}${count.index}"
  }
}
