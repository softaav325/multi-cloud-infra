# ------------------Make public DNS zone------------
resource "aws_route53_zone" "myzone" {
  name = var.my_dns
}

# ------------- Create vpc PROD-----------------------
module "create_prod_vpc" {
  source       = "../modules/vpc/"
  network_name = "Network-prod-vpc"
  region       = var.region
}

# ------------- Create instances PROD-----------------------
module "create_prod_instance" {
  source     = "../modules/instance/"
  server_count = 2
  name       = "vmprod-"
  ami_id     = var.ami_id
  subnet_id  = module.create_prod_vpc.subnet_id
  key_name   = var.key_name
  user_data_path = "start.sh"
  region     = var.region
}

# ------------- Create local var ip instances-----------------------
locals {
  ip = module.create_prod_instance.public_ips
}

# ------------- Create DNS rec-----------------------
module "create_dns_rec" {
  source          = "../modules/dnsrec/"
  name_dns_zone   = ["prodinfra.${var.my_dns}", "prodservice.${var.my_dns}"]
  ip_instance     = local.ip
  aws_dns_zone_id = aws_route53_zone.myzone.zone_id
}

# ------------- Create EKS Cluster PROD -----------------------
module "create_prod_eks" {
  source        = "../modules/eks/"
  cluster_name  = "prod-eks-cluster"
  vpc_id        = module.create_prod_vpc.vpc_id
  subnet_ids    = [module.create_prod_vpc.subnet_id]
  region        = var.region
  cpu_node_type = "t3.large"
  gpu_node_type  = "p3.2xlarge"
  cpu_min_size  = 2
  cpu_max_size  = 5
  gpu_min_size  = 1
  gpu_max_size  = 3
}
