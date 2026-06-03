output "public_ips" {
  description = "List of public IP addresses"
  value       = [for nic in azurerm_network_interface.this : nic.private_ip_address]
}
