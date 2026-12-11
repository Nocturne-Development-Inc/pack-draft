terraform {
  required_version = ">= 1.17.2"

  required_providers {
    auth0 = {
      source  = "auth0/auth0"
      version = "~> 1.60"
    }

    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.73"
    }

    random = {
      source  = "hashicorp/random"
      version = "~> 3.6"
    }
  }
}
