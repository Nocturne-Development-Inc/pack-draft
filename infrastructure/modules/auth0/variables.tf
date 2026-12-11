variable "environment" {
  type        = string
  description = "Environment name (development, staging, production)."
  default     = ""
}

variable "project_name" {
  type        = string
  description = "Project name prefix for Auth0 and AWS resources."
  default     = ""
}

variable "api_audience" {
  type        = string
  description = "API identifier (audience) for the Auth0 resource server."
  default     = ""
}

variable "app_scheme" {
  type        = string
  description = "Custom URL scheme for the mobile app (used for callbacks and logouts)."
  default     = ""
}

variable "ios_bundle_id" {
  type        = string
  description = "iOS bundle identifier. When non-blank, iOS callback and logout URLs are added to the native app."
  default     = ""
}

variable "android_package" {
  type        = string
  description = "Android application ID. When non-blank, Android callback and logout URLs are added to the native app."
  default     = ""
}

variable "claims_namespace" {
  type        = string
  description = "Namespace URI for custom access token claims. Must end with '/'."
  default     = ""
}

variable "google_client_id" {
  type        = string
  description = "Google OAuth client ID. Leave blank to disable the Google connection."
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
  description = "Apple Services ID. Leave blank to disable the Apple connection."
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
  description = "Email addresses for pre-verified test users created in the database connection."
  default     = []
}

variable "secret_name_prefix" {
  type        = string
  description = "AWS Secrets Manager prefix (for example, pack-draft/development)."
  default     = ""
}
