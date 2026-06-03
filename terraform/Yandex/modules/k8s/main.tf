# ------------- Yandex Managed Kubernetes Cluster -----------------
resource "yandex_kubernetes_cluster" "this" {
  name       = var.cluster_name
  subnet_id  = var.subnet_id
  
  # Base CPU node group
  node_pool {
    name       = "cpu-pool"
    platform_id = "standard-v3"
    version    = "1.27.x"
    scale      = {
      type = "AUTO"
      min  = var.cpu_min_size
      max  = var.cpu_max_size
    }
    group = {
      # CPU Instance settings
      instance_type = var.cpu_node_type
    }
  }

  # GPU node group
  node_pool {
    name       = "gpu-pool"
    platform_id = "gpu-v2"
    version    = "1.27.x"
    scale      = {
      type = "AUTO"
      min  = var.gpu_min_size
      max  = var.gpu_max_size
    }
    group = {
      # GPU Instance settings
      instance_type = var.gpu_node_type
    }
  }
}
