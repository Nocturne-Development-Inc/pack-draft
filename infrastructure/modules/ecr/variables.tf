variable "project_name" {
  description = "Short name used in resource tags and name prefixes."
  type        = string
}

variable "environment" {
  description = "Environment name (development, staging, or production)."
  type        = string

  validation {
    condition     = contains(["development", "staging", "production"], var.environment)
    error_message = "environment must be development, staging, or production."
  }
}

variable "protect_resources" {
  description = "When false, allow force-deleting the repository even if it still has images."
  type        = bool
}

variable "repository_name_suffix" {
  description = "Suffix after the name prefix for the repository name (for example api)."
  type        = string
  default     = "api"
}

variable "lifecycle_keep_count" {
  description = "Number of most recent images to keep."
  type        = number
  default     = 10

  validation {
    condition     = var.lifecycle_keep_count >= 1
    error_message = "lifecycle_keep_count must be at least 1."
  }
}
