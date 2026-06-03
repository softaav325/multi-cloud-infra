# ------------------Make public DNS zone------------
resource "aws_route53_zone" "myzone" {
  name = var.my_dns
}

# ------------- Create vpc DEPLOY-----------------------
module "create_deploy_vpc" {
  source       = "../modules/vpc/"
  network_name = "Network-deploy-vpc"
  region       = var.region
}

# ------------- Create instances DEPLOY-----------------------
module "create_deploy_instance" {
  source     = "../modules/instance/"
  server_count = 2
  name       = "vmdev-"
  ami_id     = var.ami_id
  subnet_id  = module.create_deploy_vpc.subnet_id
  key_name   = var.key_name
  user_data_path = "start.sh"
  region     = var.region
}

# ------------- Create local var ip instances-----------------------
locals {
  ip = module.create_deploy_instance.public_ips
}

# ------------- Create DNS rec-----------------------
module "create_dns_rec" {
  source          = "../modules/dnsrec/"
  name_dns_zone   = ["testinfra.${var.my_dns}", "testservice.${var.my_dns}"]
  ip_instance     = local.ip
  aws_dns_zone_id = aws_route53_zone.myzone.zone_id
}
