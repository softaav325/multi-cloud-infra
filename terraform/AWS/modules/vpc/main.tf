# ------------- Create resource VPC -----------------------
resource "aws_vpc" "vpc-1" {
  cidr_block           = "10.0.0.0/16"
  tags = {
    Name = var.network_name
  }
}

# ------------- Create resource subnet -----------------------
resource "aws_subnet" "subnet-1" {
  vpc_id            = aws_vpc.vpc-1.id
  cidr_block        = "10.10.10.0/24"
  map_public_ip_on_launch = true
  
  tags = {
    Name = "${var.network_name}-subnet"
  }
}
