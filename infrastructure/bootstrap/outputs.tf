output "state_bucket_name" {
  description = "S3 bucket that holds Terraform state and lockfiles."
  value       = aws_s3_bucket.terraform_state.id
}

output "certificate_arn" {
  description = "ACM certificate ARN for the API hostname. Pass into deployer tfvars."
  value       = aws_acm_certificate.api.arn
}

output "certificate_validation_cname_name" {
  description = "DNS validation CNAME name to add at your DNS host."
  value       = local.certificate_validation.resource_record_name
}

output "certificate_validation_cname_value" {
  description = "DNS validation CNAME value to add at your DNS host."
  value       = local.certificate_validation.resource_record_value
}
