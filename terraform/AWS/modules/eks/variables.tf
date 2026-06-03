variable "region" {
  description = "AWS region"
  type        = string
  default     = "us-east-1"
}

variable "cluster_name" {
  description = "Name of the EKS cluster"
  type        = string
}

variable "vpc_id" {
  description = "VPC ID where EKS will be deployed"
  type        = string
}

variable "subnet_ids" {
  description = "List of subnet IDs for EKS"
  type        = list(string)
}

variable "cpu_node_type" {
  description = "Instance type for CPU node group"
  type        = string
  default     = "t3.medium"
}

variable "gpu_node_type" {
  description = "Instance type for GPU node group"
  type        = string
  default     = "p3.2xlarge"
}

variable "cpu_min_size" {
  description = "Minimum size of CPU node group"
  type        = number
  default     = 1
}

variable "cpu_max_size" {
  description = "Maximum size of CPU node group"
  type        = number
  default     = 3
}

variable "gpu_min_size" {
  description = "Minimum size of GPU node group"
  type        = number
  default     = 0
}

variable "gpu_max_size" {
  description = "Maximum size of GPU node group"
  type        = number
  default     = 2
}
