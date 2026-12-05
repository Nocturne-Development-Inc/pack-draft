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

output "vpc_id" {
  description = "ID of the development VPC."
  value       = module.network.vpc_id
}

output "vpc_cidr_block" {
  description = "IPv4 CIDR of the development VPC."
  value       = module.network.vpc_cidr_block
}

output "public_subnet_ids" {
  description = "Public subnet IDs."
  value       = module.network.public_subnet_ids
}

output "private_subnet_ids" {
  description = "Private subnet IDs."
  value       = module.network.private_subnet_ids
}

output "isolated_subnet_ids" {
  description = "Isolated subnet IDs."
  value       = module.network.isolated_subnet_ids
}

output "endpoint_security_group_id" {
  description = "Security group ID for interface VPC endpoints."
  value       = module.network.endpoint_security_group_id
}

output "db_endpoint" {
  description = "Aurora writer endpoint hostname."
  value       = module.database.endpoint
}

output "db_port" {
  description = "Aurora cluster port."
  value       = module.database.port
}

output "db_name" {
  description = "Initial database name."
  value       = module.database.database_name
}

output "db_master_user_secret_arn" {
  description = "Secrets Manager ARN for the managed master password."
  value       = module.database.master_user_secret_arn
  sensitive   = true
}

output "db_security_group_id" {
  description = "Security group ID attached to the Aurora cluster."
  value       = module.database.security_group_id
}
