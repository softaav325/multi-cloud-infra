variable "region" {
  description = "AWS region"
  type        = string
  default     = "us-east-1"
}

variable "my_dns" {
  description = "Domain name"
  type        = string
}

variable "ami_id" {
  description = "AMI ID for the instance"
  type        = string
}

variable "key_name" {
  description = "SSH Key pair name"
  type        = string
}

variable "folder" {
  description = "Folder/Project name"
  type        = string
}
