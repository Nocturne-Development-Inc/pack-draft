resource "aws_acm_certificate" "api" {
  domain_name       = var.api_domain_name
  validation_method = "DNS"

  lifecycle {
    create_before_destroy = true
  }

  tags = {
    Name = "${local.name_prefix}-api"
  }
}

locals {
  certificate_validation = tolist(aws_acm_certificate.api.domain_validation_options)[0]
}
