output "oidc_provider_arn" {
  description = "GitHub Actions OIDC provider ARN."
  value       = aws_iam_openid_connect_provider.github.arn
}

output "permissions_boundary_arn" {
  description = "Permissions boundary ARN for roles under /pack-draft/."
  value       = aws_iam_policy.permissions_boundary.arn
}

output "terraform_role_arn" {
  description = "GitHub Actions role for terraform plan/apply (Environment development)."
  value       = aws_iam_role.terraform.arn
}

output "plan_role_arn" {
  description = "GitHub Actions role for pull_request terraform plan."
  value       = aws_iam_role.plan.arn
}
