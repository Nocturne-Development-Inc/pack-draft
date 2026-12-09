data "aws_secretsmanager_secret" "auth0_m2m" {
  name = "${var.secret_name_prefix}/auth0-m2m"
}

resource "aws_secretsmanager_secret_version" "auth0_m2m" {
  secret_id = data.aws_secretsmanager_secret.auth0_m2m.id
  secret_string = jsonencode({
    client_id     = auth0_client.m2m.client_id
    client_secret = data.auth0_client.m2m.client_secret
    domain        = data.auth0_tenant.current.domain
  })
}

resource "aws_secretsmanager_secret" "test_users" {
  name                    = "${var.secret_name_prefix}/auth0-test-users"
  description             = "Pre-verified Auth0 test user passwords."
  recovery_window_in_days = 0

  tags = {
    Name = "${local.name_prefix}-auth0-test-users"
  }
}

resource "aws_secretsmanager_secret_version" "test_users" {
  secret_id = aws_secretsmanager_secret.test_users.id
  secret_string = jsonencode({
    for email, pw in random_password.test_user : email => pw.result
  })
}
