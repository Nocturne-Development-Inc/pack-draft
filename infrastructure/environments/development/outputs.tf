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

output "s3_prefix_list_id" {
  description = "Prefix list ID for the S3 gateway endpoint."
  value       = module.network.s3_prefix_list_id
}

output "alb_security_group_id" {
  description = "Security group ID for the API ALB."
  value       = aws_security_group.alb.id
}

output "api_task_security_group_id" {
  description = "Security group ID for API ECS tasks."
  value       = aws_security_group.api_task.id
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

output "db_master_username" {
  description = "Aurora master username (DB_USER)."
  value       = module.database.master_username
}

output "ecr_repository_url" {
  description = "ECR repository URL for the API image."
  value       = module.ecr.repository_url
}

output "ecr_repository_arn" {
  description = "ECR repository ARN for the API image."
  value       = module.ecr.repository_arn
}

output "lambda_security_group_id" {
  description = "Shared security group ID for API lambdas."
  value       = aws_security_group.lambda.id
}

output "lambda_ecr_repository_urls" {
  description = "ECR repository URLs keyed by lambda name."
  value       = { for name, repo in module.lambda_ecr : name => repo.repository_url }
}

output "lambda_function_names" {
  description = "Lambda function names keyed by lambda name (only functions with an image tag)."
  value       = { for name, fn in module.lambda : name => fn.function_name }
}

output "lambda_function_arns" {
  description = "Lambda function ARNs keyed by lambda name (only functions with an image tag)."
  value       = { for name, fn in module.lambda : name => fn.function_arn }
}

output "alb_dns_name" {
  description = "ALB DNS name. Add a CNAME from api_domain_name to this value at your DNS host."
  value       = module.ecs.alb_dns_name
}

output "ecs_cluster_name" {
  description = "ECS cluster name for the API."
  value       = module.ecs.cluster_name
}

output "ecs_service_name" {
  description = "ECS service name for the API."
  value       = module.ecs.service_name
}

output "ecs_task_family" {
  description = "ECS task definition family for the API."
  value       = module.ecs.task_family
}

output "auth0_m2m_secret_arn" {
  description = "Secrets Manager ARN for Auth0 M2M credentials (written by the Auth0 root)."
  value       = aws_secretsmanager_secret.auth0_m2m.arn
}

output "posthog_secret_arn" {
  description = "Secrets Manager ARN for the PostHog API key."
  value       = aws_secretsmanager_secret.posthog.arn
}

output "auth0_terraform_secret_arn" {
  description = "Secrets Manager ARN for Auth0 Terraform provider credentials (value set by hand)."
  value       = aws_secretsmanager_secret.auth0_terraform.arn
}

output "auth0_terraform_secret_name" {
  description = "Secrets Manager name for Auth0 Terraform provider credentials."
  value       = aws_secretsmanager_secret.auth0_terraform.name
}
