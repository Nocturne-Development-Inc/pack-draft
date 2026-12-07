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

  validation {
    condition     = can(regex("^[^/]+/[^/]+$", var.github_repository))
    error_message = "github_repository must be owner/name (no @IDs; use github_owner_id and github_repository_id)."
  }
}

variable "github_owner_id" {
  description = "GitHub numeric owner (org/user) ID for immutable OIDC sub claims (repos created after 2026-07-15)."
  type        = string

  validation {
    condition     = can(regex("^[0-9]+$", var.github_owner_id))
    error_message = "github_owner_id must be a numeric GitHub owner ID."
  }
}

variable "github_repository_id" {
  description = "GitHub numeric repository ID for immutable OIDC sub claims (repos created after 2026-07-15)."
  type        = string

  validation {
    condition     = can(regex("^[0-9]+$", var.github_repository_id))
    error_message = "github_repository_id must be a numeric GitHub repository ID."
  }
}

variable "state_bucket_name" {
  description = "Terraform state bucket from bootstrap (state_bucket_name output)."
  type        = string
}
