locals {
  name_prefix = "${var.project_name}-${var.environment}"
  az_names    = slice(sort(data.aws_availability_zones.available.names), 0, 2)
  azs = {
    for idx, az in local.az_names : az => {
      index = idx
      name  = az
    }
  }
  nat_azs = toset(
    var.nat_mode == "none" ? [] : (
      var.nat_mode == "single" ? [local.az_names[0]] : local.az_names
    )
  )
}

data "aws_availability_zones" "available" {
  state = "available"

  filter {
    name   = "opt-in-status"
    values = ["opt-in-not-required"]
  }
}

data "aws_region" "current" {}

data "aws_caller_identity" "current" {}

data "aws_partition" "current" {}

resource "aws_vpc" "main" {
  cidr_block           = var.vpc_cidr
  enable_dns_support   = true
  enable_dns_hostnames = true

  tags = {
    Name = local.name_prefix
  }
}

resource "aws_default_security_group" "main" {
  vpc_id = aws_vpc.main.id

  tags = {
    Name = "${local.name_prefix}-default-unused"
  }
}

resource "aws_internet_gateway" "main" {
  vpc_id = aws_vpc.main.id

  tags = {
    Name = "${local.name_prefix}-igw"
  }
}
