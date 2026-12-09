output "issuer" {
  description = "Auth0 tenant issuer URL."
  value       = module.auth0.issuer
}

output "audience" {
  description = "Auth0 API audience identifier."
  value       = module.auth0.audience
}

output "native_client_id" {
  description = "Client ID for the native mobile Auth0 application."
  value       = module.auth0.native_client_id
}

output "m2m_secret_arn" {
  description = "ARN of the AWS Secrets Manager secret holding the Auth0 M2M credentials."
  value       = module.auth0.m2m_secret_arn
}

output "test_users_secret_arn" {
  description = "ARN of the AWS Secrets Manager secret holding the Auth0 test user passwords."
  value       = module.auth0.test_users_secret_arn
}
