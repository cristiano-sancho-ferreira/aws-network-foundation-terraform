################@
# foundation
#################
data "aws_caller_identity" "current" {}
data "aws_region" "current" {}

module "kms" {
  source              = "./modules/kms"
  alias               = "alias/foundation-${var.organization_name}-${var.environment}-kms"
  description         = "Foundation KMS"
  enable_key_rotation = true
  # key_policy          = data.aws_iam_policy_document.foundation-kms-key.json
  common_tags = var.common_tags
}

resource "aws_ssm_parameter" "kms_key_arn" {
  count       = 1
  name        = "/Foundation/KMS/keyARN"
  type        = "String"
  value       = module.kms.kms_key_arn
  description = "KMS Key ARN part of Foundations module"
  tags        = var.common_tags
}

resource "aws_ssm_parameter" "kms_key_id" {
  count       = 1
  name        = "/Foundation/KMS/keyId"
  type        = "String"
  value       = module.kms.kms_key_id
  description = "KMS Key ID part of Foundations module"
  tags        = var.common_tags
}


