module "security" {
  source = "./modules/kms"
}

module "disaster_recovery" {
  source      = "./modules/backup"
  kms_key_arn = module.security.key_arn
}

module "integration" {
  source                = "./modules/privatelink"
  vpc_id                = module.vpc.vpc_id
  private_subnet_ids    = module.vpc.private_subnets
  endpoint_sg_id        = module.vpc.endpoint_sg_id
  external_service_name = "com.amazonaws.vpce.region.service-id"
}
