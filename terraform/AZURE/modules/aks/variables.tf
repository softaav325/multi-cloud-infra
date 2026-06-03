variable "resource_group_name" {
  description = "Name of the resource group"
  type        = string
}

variable "location" {
  description = "Azure region"
  type        = string
  default     = "East US"
}

variable "cluster_name" {
  description = "Name of the AKS cluster"
  type        = string
}

variable "subnet_id" {
  description = "Subnet ID for the AKS cluster"
  type        = string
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

variable "cpu_min_count" {
  description = "Minimum count of CPU nodes"
  type        = number
  default     = 1
}

variable "cpu_max_count" {
  description = "Maximum count of CPU nodes"
  type        = number
  default     = 3
}

variable "gpu_min_count" {
  description = "Minimum count of GPU nodes"
  type        = number
  default     = 0
}

variable "gpu_max_count" {
  description = "Maximum count of GPU nodes"
  type        = number
  default     = 2
}
