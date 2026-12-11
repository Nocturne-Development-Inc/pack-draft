# Stub only: no production state bucket exists yet. Validate with `-backend=false`.
terraform {
  backend "s3" {
    bucket       = ""
    key          = "production/auth0/terraform.tfstate"
    region       = "us-west-2"
    encrypt      = true
    use_lockfile = true
  }
}
