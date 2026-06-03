# ------------- Azure Kubernetes Service (AKS) -----------------------
resource "azurerm_kubernetes_cluster" "this" {
  name                = var.cluster_name
  location            = var.location
  resource_group_name = var.resource_group_name
  dns_prefix          = "${var.cluster_name}-dns"

  default_node_pool {
    name       = "systempool"
    vm_size    = var.cpu_node_type
    node_count = var.cpu_min_count
    vnet_subnet_id = var.subnet_id
  }

  identity {
    type = "SystemAssigned"
  }

  tags = {
    Environment = "Production"
  }
}

# ------------- GPU Node Pool ---------------------------------------
resource "azurerm_kubernetes_cluster_node_pool" "gpu" {
  name                = "gpunodes"
  kubernetes_cluster_id = azurerm_kubernetes_cluster.this.id
  vm_size             = var.gpu_node_type
  node_count          = var.gpu_min_count
  vnet_subnet_id      = var.subnet_id
  
  # Enable autoscaling
  auto_scaling_enabled = true
  min_count           = var.gpu_min_count
  max_count           = var.gpu_max_count

  node_labels = {
    "accelerator" = "gpu"
  }
}

# ------------- CPU Autoscaling Pool --------------------------------
resource "azurerm_kubernetes_cluster_node_pool" "cpu_auto" {
  name                = "cpuautoscaling"
  kubernetes_cluster_id = azurerm_kubernetes_cluster.this.id
  vm_size             = var.cpu_node_type
  node_count          = var.cpu_min_count
  vnet_subnet_id      = var.subnet_id
  
  auto_scaling_enabled = true
  min_count           = var.cpu_min_count
  max_count           = var.cpu_max_count
}
