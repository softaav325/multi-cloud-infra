output "ext_ip_lb" {
  value = yandex_vpc_address.static-ip.external_ipv4_address[0].address
}