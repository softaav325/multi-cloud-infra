# ------------- Create a resource record -----------------------
resource "aws_route53_record" "rs_dev_infra" {
  count   = length(var.name_dns_zone)
  zone_id = var.aws_dns_zone_id
  name    = "${var.name_dns_zone[count.index]}"
  type    = "A"
  ttl     = 200
  records = [var.ip_instance[count.index]]
}
