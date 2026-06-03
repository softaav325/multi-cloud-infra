variable "vpc_id" {
  description = "The ID of the VPC"
  type        = string
}

variable "ports" {
  description = "List of ports to open"
  type        = list(number)
}
