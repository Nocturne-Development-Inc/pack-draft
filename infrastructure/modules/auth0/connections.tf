resource "auth0_connection" "email_password" {
  name     = "${local.name_prefix}-email"
  strategy = "auth0"

  options {
    password_policy        = "good"
    brute_force_protection = true
    requires_username      = false
    disable_signup         = false
  }
}

resource "auth0_connection_clients" "email_password" {
  connection_id   = auth0_connection.email_password.id
  enabled_clients = [auth0_client.native.id]
}

resource "auth0_attack_protection" "main" {
  brute_force_protection {
    enabled      = true
    max_attempts = 10
    shields      = ["block", "user_notification"]
    mode         = "count_per_identifier_and_ip"
  }

  suspicious_ip_throttling {
    enabled = true
    shields = ["admin_notification", "block"]
  }
}

resource "auth0_connection" "google" {
  count = var.google_client_id != "" ? 1 : 0

  name     = "google-oauth2"
  strategy = "google-oauth2"

  options {
    client_id     = var.google_client_id
    client_secret = var.google_client_secret
    scopes        = ["email", "profile"]
  }
}

resource "auth0_connection_clients" "google" {
  count = var.google_client_id != "" ? 1 : 0

  connection_id   = auth0_connection.google[0].id
  enabled_clients = [auth0_client.native.id]
}

resource "auth0_connection" "apple" {
  count = var.apple_services_id != "" ? 1 : 0

  name     = "apple"
  strategy = "apple"

  options {
    client_id     = var.apple_services_id
    team_id       = var.apple_team_id
    key_id        = var.apple_key_id
    client_secret = var.apple_private_key
    scopes        = ["email", "name"]
  }
}

resource "auth0_connection_clients" "apple" {
  count = var.apple_services_id != "" ? 1 : 0

  connection_id   = auth0_connection.apple[0].id
  enabled_clients = [auth0_client.native.id]
}
