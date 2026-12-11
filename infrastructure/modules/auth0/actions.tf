resource "auth0_action" "post_login" {
  name    = "${local.name_prefix}-post-login"
  runtime = "node22"
  deploy  = true
  code    = file("${path.module}/actions/post-login.js")

  supported_triggers {
    id      = "post-login"
    version = "v3"
  }

  secrets {
    name  = "CLAIMS_NAMESPACE"
    value = var.claims_namespace
  }

  secrets {
    name  = "MGMT_DOMAIN"
    value = data.auth0_tenant.current.domain
  }

  secrets {
    name  = "MGMT_CLIENT_ID"
    value = auth0_client.m2m.client_id
  }

  secrets {
    name  = "MGMT_CLIENT_SECRET"
    value = data.auth0_client.m2m.client_secret
  }

  lifecycle {
    precondition {
      condition     = endswith(var.claims_namespace, "/")
      error_message = "claims_namespace must end with '/'."
    }
  }
}

resource "auth0_trigger_actions" "post_login" {
  trigger = "post-login"

  actions {
    id           = auth0_action.post_login.id
    display_name = auth0_action.post_login.name
  }
}

resource "auth0_action" "pre_user_registration" {
  name    = "${local.name_prefix}-pre-user-registration"
  runtime = "node22"
  deploy  = true
  code    = file("${path.module}/actions/pre-user-registration.js")

  supported_triggers {
    id      = "pre-user-registration"
    version = "v2"
  }
}

resource "auth0_trigger_actions" "pre_user_registration" {
  trigger = "pre-user-registration"

  actions {
    id           = auth0_action.pre_user_registration.id
    display_name = auth0_action.pre_user_registration.name
  }
}
