variable "region" {
  description = "The AWS region to deploy resources"
  type        = string
}

variable "common_tags" {
  description = "Tags padrão aplicadas a todos os recursos"
  type        = map(string)
  default = {
    ManagedBy  = "terraform"
    Owner      = "sancho"
    aws-apn-id = "pc:0000000000000000000000000"
  }
}


variable "organization_name" {
  description = "Name of the organization"
  type        = string
}

variable "environment" {
  description = "Environment name"
  type        = string
}


variable "application_name" {
  description = "Name of the application"
  type        = string
  default     = "sdlf"
}

variable "account_client" {
  type = string
}

# Network configuration

variable "vpc_cidr" {
  type        = string
  description = "VPC IPv4 CIDR"
}

variable "subnet_1_cidr" {
  type        = string
  description = "IPv4 CIDR for Private subnet 1"
}

variable "subnet_2_cidr" {
  type        = string
  description = "IPv4 CIDR for Private subnet 2"
}

variable "subnet_3_cidr" {
  type        = string
  description = "IPv4 CIDR for Public subnet 3"
}

variable "subnet_4_cidr" {
  type        = string
  description = "IPv4 CIDR for Public subnet 4"
}

variable "subnet_5_cidr" {
  type        = string
  description = "IPv4 CIDR for Private subnet 1"
}

variable "subnet_6_cidr" {
  type        = string
  description = "IPv4 CIDR for Private subnet 2"
}

variable "subnet_7_cidr" {
  type        = string
  description = "IPv4 CIDR for Public subnet 3"
}

variable "subnet_8_cidr" {
  type        = string
  description = "IPv4 CIDR for Public subnet 4"
}


variable "customer_gateway_bgp_asn" {
  description = "The ASN of your customer gateway device. The Border Gateway Protocol (BGP) Autonomous System Number (ASN) in the range of 1 – 2,147,483,647 is supported."
  type        = number
  default     = null
}
variable "customer_gateway_ip_address" {
  description = "Specify the internet-routable IP address for your gateway's external interface; the address must be static and may be behind a device performing network address translation (NAT)."
  type        = string
  default     = null
}
variable "customer_gateway_type" {
  description = "(Required) The type of customer gateway. The only type AWS supports at this time is \"ipsec.1\"."
  type        = string
  default     = null
}
variable "customer_gateway_device_name" {
  description = "(Optional) Enter a name for the customer gateway device."
  type        = string
  default     = null
}
variable "customer_gateway_certificate_arn" {
  description = "(Optional) The ARN of a private certificate provisioned in AWS Certificate Manager (ACM)."
  type        = string
  default     = null
}

variable "virtual_private_gateways_amazon_side_asn" {
  description = "(Optional) The Autonomous System Number (ASN) for the Amazon side of the gateway. If you don't specify an ASN, the virtual private gateway is created with the default ASN."
  type        = number
  default     = null
}
variable "virtual_private_gateways_availability_zone" {
  description = "(Optional) The Availability Zone for the virtual private gateway."
  type        = string
  default     = null
}

variable "vpn_connection" {
  description = "VPN Connection configuration"
  type        = map(string)
  default = {
    enabled = false
    name    = "my-vpn"
  }
}

variable "account_ids" {
  type = set(string)
  default = [
    "590183888068",
    "390844777011",
    "794038248330",
    "982081085458",
    "767398138109",
    "442426852267",
    "123456789012"
  ]
}
