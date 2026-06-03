#--------------------------Create security group-------------------------
resource "aws_security_group" "secgroup" {
  name        = "security-group"
  description = "security group for vpc"
  vpc_id      = var.vpc_id

  dynamic "ingress" {
    for_each = var.ports
    content {
      from_port       = ingress.value
      to_port         = ingress.value
      protocol        = "tcp"
      cidr_blocks     = ["0.0.0.0/0"]
      description     = "Allow port ${ingress.value}"
    }
  }

  egress {
    from_port       = 0
    to_port         = 0
    protocol        = "-1"
    cidr_blocks     = ["0.0.0.0/0"]
    description     = "Allow all outgoing traffic"
  }

  tags = {
    Name = "security-group"
  }
}
