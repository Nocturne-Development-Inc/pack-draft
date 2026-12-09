variable "aws_region" {
  type        = string
  description = "AWS region for Secrets Manager resources."
  default     = "us-west-2"
}

variable "environment" {
  type        = string
  description = "Environment name."
  default     = "development"
}

variable "project_name" {
  type        = string
  description = "Project name prefix."
  default     = "pack-draft"
}

variable "api_audience" {
  type        = string
  description = "API identifier (audience) for the Auth0 resource server."
  default     = ""
}

variable "app_scheme" {
  type        = string
  description = "Custom URL scheme for the mobile app."
  default     = ""
}

variable "ios_bundle_id" {
  type        = string
  description = "iOS bundle identifier."
  default     = ""
}

variable "android_package" {
  type        = string
  description = "Android application ID."
  default     = ""
}

variable "claims_namespace" {
  type        = string
  description = "Namespace URI for custom access token claims. Must end with '/'."
  default     = ""
}

variable "google_client_id" {
  type        = string
  description = "Google OAuth client ID. Leave blank to disable Google."
  default     = ""
}

variable "google_client_secret" {
  type        = string
  description = "Google OAuth client secret."
  default     = ""
  sensitive   = true
}

variable "apple_services_id" {
  type        = string
  description = "Apple Services ID. Leave blank to disable Apple."
  default     = ""
}

variable "apple_team_id" {
  type        = string
  description = "Apple Developer Team ID."
  default     = ""
}

variable "apple_key_id" {
  type        = string
  description = "Apple Sign In private key ID."
  default     = ""
}

variable "apple_private_key" {
  type        = string
  description = "Apple Sign In private key (PEM)."
  default     = ""
  sensitive   = true
}

variable "test_user_emails" {
  type        = list(string)
  description = "Email addresses for pre-verified test users."
  default     = []
}
