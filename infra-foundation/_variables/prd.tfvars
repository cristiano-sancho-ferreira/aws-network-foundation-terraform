region             = "us-east-1"
organization_name  = "vicunha"
environment        = "prd"
package_buildspec  = "buildspec.yaml"
build_timeout      = "30"
build_compute_type = "BUILD_GENERAL1_SMALL"
build_image        = "aws/codebuild/standard:7.0"
common_tags = {
  "Name"    = "Foundation"
  "Projeto" = "Foundation Infra"
  "Fase"    = "Network"
}

#############################################################################
# Network Configuration
#############################################################################
vpc_cidr      = "10.251.0.0/16"
subnet_1_cidr = "10.251.0.0/22"
subnet_2_cidr = "10.251.4.0/22"
subnet_3_cidr = "10.251.12.0/22"
subnet_4_cidr = "10.251.16.0/22"
subnet_5_cidr = "10.251.24.0/22"
subnet_6_cidr = "10.251.28.0/22"
subnet_7_cidr = "10.251.36.0/22"
subnet_8_cidr = "10.251.40.0/22"

#############################################################################
# VPN Connection
#############################################################################
customer_gateway_bgp_asn                 = 65000
customer_gateway_ip_address              = "172.83.124.10" # Solicitar ao cliente
customer_gateway_type                    = "ipsec.1"       #(Required) The only type AWS supports at this time is ipsec.1
customer_gateway_device_name             = "CGW"
virtual_private_gateways_amazon_side_asn = 65001 #Solicitar ao cliente

#############################################################################
