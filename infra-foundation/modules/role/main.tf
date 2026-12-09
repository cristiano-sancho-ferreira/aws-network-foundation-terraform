
# # update the role to allow cross-account access
# data "aws_iam_policy_document" "codebuild_cross_account" {
#   statement {
#     sid    = "AssumeRole"
#     effect = "Allow"
#     actions = [
#       "sts:AssumeRole"
#     ]
#     resources = [
#       for account_id in var.account_ids :
#       "arn:aws:iam::${account_id}:role/${var.application_name}-cross-account-role"
#     ]
#   }
# }



# # Adiciona a política inline ao role existente
# resource "aws_iam_role_policy" "codebuild_cross_account" {
#   provider = aws.matriz
#   name     = "portal-4insights-cross-account-policy"
#   role     = "codebuild-solucion-install-service-role"
#   policy   = data.aws_iam_policy_document.codebuild_cross_account.json
# }

###########################################

# Primeiro, obtemos o ARN da policy
data "aws_iam_policy" "cross_account_policy" {
  provider = aws.matriz
  name     = "portal-4insights-cross-account-policy"
}

## Commentado Alam 23/02/2025
## Listamos todas as entidades (roles, users, groups) que têm a policy anexada
#resource "null_resource" "delete_cross_account_policy" {
#  provisioner "local-exec" {
#    command = <<-EOT
#      aws iam delete-policy --policy-arn ${data.aws_iam_policy.cross_account_policy.arn}
#      echo "Policy deletada com sucesso"
#    EOT
#  }
#}
#
#
# Criação da Policy
#resource "aws_iam_policy" "cross_account_policy" {
#  provider    = aws.matriz
#  name        = "portal-4insights-cross-account-policy"
#  description = "Policy to allow cross account access to the role"
#  policy      = data.aws_iam_policy_document.cross_account_policy.json
#
#  depends_on = [null_resource.delete_cross_account_policy]
#}
#
## update the role to allow cross-account access
#data "aws_iam_policy_document" "cross_account_policy" {
#  statement {
#    sid    = "AssumeRole"
#    effect = "Allow"
#    actions = [
#      "sts:AssumeRole"
#    ]
#    resources = [
#      for account_id in var.account_ids :
#      "arn:aws:iam::${account_id}:role/${var.application_name}-cross-account-role"
#    ]
#  }
#}
#
## Anexando a Policy à Role
#resource "aws_iam_role_policy_attachment" "policy_attach" {
#  provider   = aws.matriz
#  role       = "codebuild-solucion-install-service-role"
#  policy_arn = aws_iam_policy.cross_account_policy.arn
#
#  depends_on = [null_resource.delete_cross_account_policy]
#}
#
## Output para mostrar o ARN da policy criada
#output "policy_arn" {
#  value = aws_iam_policy.cross_account_policy.arn
#}
#
#