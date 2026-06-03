variable "resource_group_name" {
  description = "Name of the Azure resource group"
  type        = string
  default     = "prod-rg"
}

variable "location" {
  description = "Azure region"
  type        = string
  default     = "East US"
}

variable "vm_size" {
  description = "Size of the Virtual Machine"
  type        = string
  default     = "Standard_DS1_v2"
}

variable "admin_username" {
  description = "Admin username for the VM"
  type        = string
  default     = "azureuser"
}

variable "admin_password" {
  description = "Admin password for the VM"
  type        = string
  sensitive   = true
}

variable "cluster_name" {
  description = "Name of the AKS cluster"
  type        = string
  default     = "prod-aks-cluster"
}

variable "cpu_node_type" {
  description = "VM size for CPU nodes"
  type        = string
  default     = "Standard_DS2_v2"
}

variable "gpu_node_type" {
  description = "VM size for GPU nodes"
  type        = string
  default     = "Standard_NC6s_v3"
}
