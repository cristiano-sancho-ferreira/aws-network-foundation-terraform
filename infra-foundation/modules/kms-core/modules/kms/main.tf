# KMS Key
resource "aws_kms_key" "this" {
  description             = var.description
  enable_key_rotation     = var.enable_key_rotation
  deletion_window_in_days = 7
  policy                  = data.aws_iam_policy_document.foundation-kms-key == null ? data.aws_iam_policy_document.this[0].json : data.aws_iam_policy_document.foundation-kms-key.json
  tags                    = var.common_tags

  lifecycle {
    ignore_changes = [policy]
  }
}

# KMS Alias
resource "aws_kms_alias" "this" {
  name          = var.alias
  target_key_id = aws_kms_key.this.key_id
}
