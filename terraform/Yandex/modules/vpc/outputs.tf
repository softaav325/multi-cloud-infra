output "vpc_subnet" {
  value = yandex_vpc_subnet.subnet-1.id
}

output "vpc_id" {
  value = yandex_vpc_network.vpc-1.id
}