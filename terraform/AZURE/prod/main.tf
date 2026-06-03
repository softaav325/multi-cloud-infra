# ------------- Azure Resource Group -----------------------
resource "azurerm_resource_group" "this" {
  name     = var.resource_group_name
  location = var.location
}

# ------------- Create VNet PROD ------------------------------
module "create_prod_vpc" {
  source              = "../modules/vpc/"
  resource_group_name = azurerm_resource_group.this.name
  location            = var.location
  vpc_name            = "prod-vnet"
  subnet_name         = "prod-subnet"
}

# ------------- Create Instances PROD -------------------------
module "create_prod_instance" {
  source              = "../modules/instance/"
  resource_group_name = azurerm_resource_group.this.name
  location            = var.location
  instance_name_prefix = "prod-vm"
  vm_size             = var.vm_size
  subnet_id           = module.create_prod_vpc.subnet_id
  admin_username      = var.admin_username
  admin_password      = var.admin_password
  server_count        = 2
}

# ------------- Create AKS Cluster PROD -----------------------
module "create_prod_aks" {
  source              = "../modules/aks/"
  resource_group_name = azurerm_resource_group.this.name
  location            = var.location
  cluster_name        = var.cluster_name
  subnet_id           = module.create_prod_vpc.subnet_id
  cpu_node_type       = var.cpu_node_type
  gpu_node_type       = var.gpu_node_type
}
