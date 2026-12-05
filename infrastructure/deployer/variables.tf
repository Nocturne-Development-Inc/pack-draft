variable "project_name" {
  description = "Short name used in resource tags and name prefixes."
  type        = string
  default     = "pack-draft"
}

variable "environment" {
  description = "Environment these deployer roles serve. Development only for this root."
  type        = string
  default     = "development"

  validation {
    condition     = var.environment == "development"
    error_message = "deployer environment must be development."
  }
}

variable "aws_region" {
  description = "AWS region for the provider (selected Region for this project)."
  type        = string
  default     = "us-west-2"
}

variable "aws_account_id" {
  description = "AWS account ID for this project (used in IAM ARNs)."
  type        = string

  validation {
    condition     = can(regex("^[0-9]{12}$", var.aws_account_id))
    error_message = "aws_account_id must be a 12-digit account ID."
  }
}

variable "github_repository" {
  description = "GitHub repository (owner/name) allowed to assume the OIDC roles."
  type        = string
  default     = "Nocturne-Development-Inc/pack-draft"
}

variable "state_bucket_name" {
  description = "Terraform state bucket from bootstrap (state_bucket_name output)."
  type        = string
}

variable "certificate_arn" {
  description = "ACM certificate ARN from bootstrap (certificate_arn output). Denied for mutation by the GHA terraform role."
  type        = string
}
