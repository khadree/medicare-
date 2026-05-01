
resource "aws_vpc_endpoint" "hospital_system_link" {
  vpc_id            = var.vpc_id
  service_name      = var.external_service_name
  vpc_endpoint_type = "Interface"

  subnet_ids         = var.private_subnet_ids
  security_group_ids = [var.endpoint_sg_id]

  private_dns_enabled = true
}
