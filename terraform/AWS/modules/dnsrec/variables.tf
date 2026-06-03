variable "aws_dns_zone_id" {
  description = "The ID of the Route53 zone"
  type        = string
}

variable "name_dns_zone" {
  description = "List of DNS record names"
  type        = list(string)
}

variable "ip_instance" {
  description = "List of instance IP addresses"
  type        = list(string)
}
