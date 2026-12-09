resource "random_password" "test_user" {
  for_each = toset(var.test_user_emails)

  length           = 24
  special          = true
  override_special = "!@#$%^&*"
}

resource "auth0_user" "test_user" {
  for_each = toset(var.test_user_emails)

  connection_name = auth0_connection.email_password.name
  email           = each.value
  email_verified  = true
  password        = random_password.test_user[each.key].result
}
