# Stub only: no staging state bucket exists yet. Validate with `-backend=false`.
terraform {
  backend "s3" {
    bucket       = ""
    key          = "staging/auth0/terraform.tfstate"
    region       = "us-west-2"
    encrypt      = true
    use_lockfile = true
  }
}
