locals {
  secret_name_prefix = "${var.project_name}/${var.environment}"
}

# Managed here after CLI import; secret value is populated out-of-band.
resource "aws_secretsmanager_secret" "auth0_terraform" {
  name                    = "${local.secret_name_prefix}/auth0-terraform"
  description             = "JSON with domain, client_id, client_secret for the Auth0 Terraform provider. Value is set by hand."
  recovery_window_in_days = 0

  tags = {
    Name = "${var.project_name}-${var.environment}-auth0-terraform"
  }
}

module "auth0" {
  source = "../../modules/auth0"

  environment          = var.environment
  project_name         = var.project_name
  api_audience         = var.api_audience
  app_scheme           = var.app_scheme
  ios_bundle_id        = var.ios_bundle_id
  android_package      = var.android_package
  claims_namespace     = var.claims_namespace
  google_client_id     = var.google_client_id
  google_client_secret = var.google_client_secret
  apple_services_id    = var.apple_services_id
  apple_team_id        = var.apple_team_id
  apple_key_id         = var.apple_key_id
  apple_private_key    = var.apple_private_key
  test_user_emails     = var.test_user_emails
  secret_name_prefix   = local.secret_name_prefix
}
