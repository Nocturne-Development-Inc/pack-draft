output "aws_region" {
  description = "AWS region this environment targets."
  value       = var.aws_region
}

output "environment" {
  description = "Environment name."
  value       = var.environment
}

output "name_prefix" {
  description = "Shared name prefix for resources in this environment."
  value       = local.name_prefix
}

output "certificate_arn" {
  description = "ACM certificate ARN for the API hostname."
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
