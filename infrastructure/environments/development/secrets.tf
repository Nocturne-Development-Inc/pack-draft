resource "aws_secretsmanager_secret" "auth0_m2m" {
  name                    = "${var.project_name}/${var.environment}/auth0-m2m"
  description             = "Auth0 M2M app credentials for the API (client_id, client_secret, domain)."
  recovery_window_in_days = 0

  tags = {
    Name = "${local.name_prefix}-auth0-m2m"
  }
}

resource "aws_secretsmanager_secret" "posthog" {
  name                    = "${var.project_name}/${var.environment}/posthog"
  description             = "PostHog project API key for the API."
  recovery_window_in_days = 0

  tags = {
    Name = "${local.name_prefix}-posthog"
  }
}

resource "aws_secretsmanager_secret" "auth0_terraform" {
  name                    = "${var.project_name}/${var.environment}/auth0-terraform"
  description             = "JSON with domain, client_id, client_secret for the Auth0 Terraform provider. Value is set by hand."
  recovery_window_in_days = 0

  tags = {
    Name = "${local.name_prefix}-auth0-terraform"
  }
}
