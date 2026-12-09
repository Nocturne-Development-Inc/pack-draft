data "auth0_tenant" "current" {}

locals {
  name_prefix = "${var.project_name}-${var.environment}"

  native_callbacks = compact([
    var.app_scheme != "" ? "${var.app_scheme}://callback" : "",
    var.ios_bundle_id != "" ? "${var.ios_bundle_id}://${data.auth0_tenant.current.domain}/ios/${var.ios_bundle_id}/callback" : "",
    var.android_package != "" ? "${var.android_package}://${data.auth0_tenant.current.domain}/android/${var.android_package}/callback" : "",
  ])

  native_logout_urls = compact([
    var.app_scheme != "" ? "${var.app_scheme}://logout" : "",
    var.ios_bundle_id != "" ? "${var.ios_bundle_id}://${data.auth0_tenant.current.domain}/ios/${var.ios_bundle_id}/logout" : "",
    var.android_package != "" ? "${var.android_package}://${data.auth0_tenant.current.domain}/android/${var.android_package}/logout" : "",
  ])
}

resource "auth0_resource_server" "api" {
  name                 = "${local.name_prefix}-api"
  identifier           = var.api_audience
  signing_alg          = "RS256"
  token_lifetime       = 3600
  allow_offline_access = true
}

resource "auth0_client" "native" {
  name                = "${local.name_prefix}-mobile"
  app_type            = "native"
  oidc_conformant     = true
  grant_types         = ["authorization_code", "refresh_token"]
  callbacks           = local.native_callbacks
  allowed_logout_urls = local.native_logout_urls

  refresh_token {
    rotation_type                = "rotating"
    expiration_type              = "expiring"
    token_lifetime               = 2592000 # 30 days; Free plan max (confirm in device spike)
    idle_token_lifetime          = 1296000 # 15 days
    leeway                       = 0
    infinite_token_lifetime      = false
    infinite_idle_token_lifetime = false
  }

  lifecycle {
    precondition {
      condition     = trimspace(var.app_scheme) != ""
      error_message = "app_scheme must not be blank."
    }
  }
}

resource "auth0_client" "m2m" {
  name            = "${local.name_prefix}-m2m"
  app_type        = "non_interactive"
  oidc_conformant = true
  grant_types     = ["client_credentials"]
}

data "auth0_client" "m2m" {
  client_id = auth0_client.m2m.client_id
}

resource "auth0_client_grant" "m2m_management" {
  client_id = auth0_client.m2m.id
  audience  = "https://${data.auth0_tenant.current.domain}/api/v2/"
  scopes    = ["read:users", "update:users"]
}
