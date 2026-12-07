output "oidc_provider_arn" {
  description = "GitHub Actions OIDC provider ARN."
  value       = aws_iam_openid_connect_provider.github.arn
}

output "permissions_boundary_arn" {
  description = "Permissions boundary ARN for roles under /pack-draft/."
  value       = aws_iam_policy.permissions_boundary.arn
}

output "deployer_role_arn" {
  description = "GitHub Actions deployer role: terraform plan/apply and app deploys (Environment development)."
  value       = aws_iam_role.deployer.arn
}
