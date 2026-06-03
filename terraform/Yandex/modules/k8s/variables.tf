variable "region" {
  description = "Yandex Cloud region"
  type        = string
  default     = "ru-central1"
}

variable "cluster_name" {
  description = "Name of the K8s cluster"
  type        = string
}

variable "subnet_id" {
  description = "Subnet ID for the cluster"
  type        = string
}

variable "cpu_node_type" {
  description = "Instance type for CPU nodes"
  type        = string
  default     = "s1-medium"
}

variable "gpu_node_type" {
  description = "Instance type for GPU nodes"
  type        = string
  default     = "gpu-g1-four"
}

variable "cpu_min_size" {
  description = "Min size for CPU group"
  type        = number
  default     = 1
}

variable "cpu_max_size" {
  description = "Max size for CPU group"
  type        = number
  default     = 3
}

variable "gpu_min_size" {
  description = "Min size for GPU group"
  type        = number
  default     = 0
}

variable "gpu_max_size" {
  description = "Max size for GPU group"
  type        = number
  default     = 2
}
