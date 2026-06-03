output "public_ips" {
  description = "Public IP addresses of the instances"
  value       = aws_instance.instance[*].public_ip
}
