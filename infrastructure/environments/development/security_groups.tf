resource "aws_security_group" "alb" {
  name        = "${local.name_prefix}-alb"
  description = "Internet-facing ALB for the API."
  vpc_id      = module.network.vpc_id

  tags = {
    Name = "${local.name_prefix}-alb"
  }
}

resource "aws_vpc_security_group_ingress_rule" "alb_https" {
  security_group_id = aws_security_group.alb.id
  description       = "HTTPS from the internet"
  cidr_ipv4         = "0.0.0.0/0"
  from_port         = 443
  to_port           = 443
  ip_protocol       = "tcp"
}

resource "aws_vpc_security_group_ingress_rule" "alb_http" {
  security_group_id = aws_security_group.alb.id
  description       = "HTTP from the internet (redirects to HTTPS)"
  cidr_ipv4         = "0.0.0.0/0"
  from_port         = 80
  to_port           = 80
  ip_protocol       = "tcp"
}

resource "aws_vpc_security_group_egress_rule" "alb_to_tasks" {
  security_group_id            = aws_security_group.alb.id
  description                  = "HTTP to API tasks"
  referenced_security_group_id = aws_security_group.api_task.id
  from_port                    = 3000
  to_port                      = 3000
  ip_protocol                  = "tcp"
}

resource "aws_security_group" "api_task" {
  name        = "${local.name_prefix}-api-task"
  description = "ECS API tasks."
  vpc_id      = module.network.vpc_id

  tags = {
    Name = "${local.name_prefix}-api-task"
  }
}

resource "aws_vpc_security_group_ingress_rule" "api_task_from_alb" {
  security_group_id            = aws_security_group.api_task.id
  description                  = "HTTP from the ALB"
  referenced_security_group_id = aws_security_group.alb.id
  from_port                    = 3000
  to_port                      = 3000
  ip_protocol                  = "tcp"
}

resource "aws_vpc_security_group_egress_rule" "api_task_to_endpoints" {
  security_group_id            = aws_security_group.api_task.id
  description                  = "HTTPS to VPC interface endpoints"
  referenced_security_group_id = module.network.endpoint_security_group_id
  from_port                    = 443
  to_port                      = 443
  ip_protocol                  = "tcp"
}

resource "aws_vpc_security_group_egress_rule" "api_task_to_s3" {
  security_group_id = aws_security_group.api_task.id
  description       = "HTTPS to S3 via gateway endpoint prefix list"
  prefix_list_id    = module.network.s3_prefix_list_id
  from_port         = 443
  to_port           = 443
  ip_protocol       = "tcp"
}

resource "aws_vpc_security_group_egress_rule" "api_task_to_database" {
  security_group_id            = aws_security_group.api_task.id
  description                  = "PostgreSQL to Aurora"
  referenced_security_group_id = module.database.security_group_id
  from_port                    = module.database.port
  to_port                      = module.database.port
  ip_protocol                  = "tcp"
}

resource "aws_vpc_security_group_ingress_rule" "endpoints_from_api_task" {
  security_group_id            = module.network.endpoint_security_group_id
  description                  = "HTTPS from API tasks"
  referenced_security_group_id = aws_security_group.api_task.id
  from_port                    = 443
  to_port                      = 443
  ip_protocol                  = "tcp"
}

# shortcut: every lambda shares one SG and can reach Aurora; split per function
# when a lambda should not touch the database.
resource "aws_security_group" "lambda" {
  name        = "${local.name_prefix}-lambda"
  description = "Shared security group for API lambdas."
  vpc_id      = module.network.vpc_id

  tags = {
    Name = "${local.name_prefix}-lambda"
  }
}

resource "aws_vpc_security_group_egress_rule" "lambda_to_endpoints" {
  security_group_id            = aws_security_group.lambda.id
  description                  = "HTTPS to VPC interface endpoints"
  referenced_security_group_id = module.network.endpoint_security_group_id
  from_port                    = 443
  to_port                      = 443
  ip_protocol                  = "tcp"
}

resource "aws_vpc_security_group_egress_rule" "lambda_to_s3" {
  security_group_id = aws_security_group.lambda.id
  description       = "HTTPS to S3 via gateway endpoint prefix list"
  prefix_list_id    = module.network.s3_prefix_list_id
  from_port         = 443
  to_port           = 443
  ip_protocol       = "tcp"
}

resource "aws_vpc_security_group_egress_rule" "lambda_to_database" {
  security_group_id            = aws_security_group.lambda.id
  description                  = "PostgreSQL to Aurora"
  referenced_security_group_id = module.database.security_group_id
  from_port                    = module.database.port
  to_port                      = module.database.port
  ip_protocol                  = "tcp"
}

resource "aws_vpc_security_group_ingress_rule" "endpoints_from_lambda" {
  security_group_id            = module.network.endpoint_security_group_id
  description                  = "HTTPS from lambdas"
  referenced_security_group_id = aws_security_group.lambda.id
  from_port                    = 443
  to_port                      = 443
  ip_protocol                  = "tcp"
}
