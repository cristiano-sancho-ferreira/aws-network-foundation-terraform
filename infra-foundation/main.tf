#############################################################################
# Infra Foundation
#############################################################################
locals {
  common_tags = merge(
    var.common_tags,
    {
      Organization = var.organization_name
      Environment  = var.environment
      Application  = var.application_name
      Project      = "Foundation"
      Created_At   = timestamp() # Data/Hora UTC
    }
  )
  organization_name = lower(var.organization_name)
}


module "network" {
  source            = "./modules/network"
  region            = var.region
  organization_name = local.organization_name
  environment       = var.environment
  common_tags       = local.common_tags
  vpc_cidr          = var.vpc_cidr
  subnet_1_cidr     = var.subnet_1_cidr
  subnet_2_cidr     = var.subnet_2_cidr
  subnet_3_cidr     = var.subnet_3_cidr
  subnet_4_cidr     = var.subnet_4_cidr
  subnet_5_cidr     = var.subnet_5_cidr
  subnet_6_cidr     = var.subnet_6_cidr
  subnet_7_cidr     = var.subnet_7_cidr
  subnet_8_cidr     = var.subnet_8_cidr
}


# module "s3" {
#   source            = "./modules/s3"
#   region            = var.region
#   organization_name = local.organization_name
#   environment       = var.environment
#   common_tags       = local.common_tags
# }







