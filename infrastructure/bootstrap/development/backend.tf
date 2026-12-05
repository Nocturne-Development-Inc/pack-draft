terraform {
  backend "s3" {
    bucket       = "pack-draft-development-terraform-state-105558605817"
    key          = "bootstrap/terraform.tfstate"
    region       = "us-west-2"
    encrypt      = true
    use_lockfile = true
  }
}
