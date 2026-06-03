variable "region" {
  description = "AWS region"
  type        = string
  default     = "us-east-1"
}

variable "server_count" {
  description = "Number of instances to create"
  type        = number
}

variable "name" {
  description = "Prefix for instance names"
  type        = string
}

variable "ami_id" {
  description = "The AMI ID to use for the instance"
  type        = string
}

variable "subnet_id" {
  description = "The subnet ID to launch instances into"
  type        = string
}

variable "key_name" {
  description = "The name of the AWS key pair for SSH"
  type        = string
}

variable "user_data_path" {
  description = "Path to the user-data script"
  type        = string
}
