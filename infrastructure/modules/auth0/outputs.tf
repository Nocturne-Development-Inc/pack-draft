output "issuer" {
  description = "Auth0 tenant issuer URL."
  value       = "https://${data.auth0_tenant.current.domain}/"
}

output "audience" {
  description = "Auth0 API audience identifier."
  value       = auth0_resource_server.api.identifier
}

output "native_client_id" {
  description = "Client ID for the native mobile Auth0 application."
  value       = auth0_client.native.client_id
}

output "m2m_secret_arn" {
  description = "ARN of the AWS Secrets Manager secret holding the Auth0 M2M credentials."
  value       = data.aws_secretsmanager_secret.auth0_m2m.arn
}

output "test_users_secret_arn" {
  description = "ARN of the AWS Secrets Manager secret holding the Auth0 test user passwords."
  value       = aws_secretsmanager_secret.test_users.arn
}
