resource "aws_ecs_task_definition" "main" {
  family                   = local.service_prefix
  network_mode             = "awsvpc"
  requires_compatibilities = ["FARGATE"]
  cpu                      = tostring(var.cpu)
  memory                   = tostring(var.memory)
  execution_role_arn       = aws_iam_role.execution.arn
  task_role_arn            = aws_iam_role.task.arn

  runtime_platform {
    operating_system_family = "LINUX"
    cpu_architecture        = "ARM64"
  }

  volume {
    name = "tmp"
  }

  container_definitions = jsonencode([
    {
      name      = var.service_name
      image     = "${var.ecr_repository_url}:bootstrap"
      essential = true
      user      = var.container_user

      # ECS Exec (SSM agent) needs a writable root filesystem, so the two cannot be combined.
      readonlyRootFilesystem = !var.enable_execute_command

      mountPoints = [
        {
          sourceVolume  = "tmp"
          containerPath = "/tmp"
          readOnly      = false
        }
      ]

      linuxParameters = {
        initProcessEnabled = true
        capabilities = {
          drop = ["ALL"]
        }
      }

      stopTimeout = 30

      portMappings = [
        {
          containerPort = var.container_port
          protocol      = "tcp"
        }
      ]

      # Uses the image's own Node runtime so the image needs no curl or shell.
      healthCheck = {
        command = [
          "CMD",
          "node",
          "-e",
          "fetch('http://127.0.0.1:${var.container_port}${var.health_check_path}').then(r=>process.exit(r.ok?0:1)).catch(()=>process.exit(1))",
        ]
        interval    = 30
        timeout     = 5
        retries     = 3
        startPeriod = var.health_check_grace_period_seconds
      }

      environment = [
        { name = "NODE_ENV", value = "production" },
        { name = "DB_HOST", value = var.db_host },
        { name = "DB_PORT", value = tostring(var.db_port) },
        { name = "DB_NAME", value = var.db_name },
        { name = "DB_USER", value = var.db_user },
        { name = "AUTH0_ISSUER", value = var.auth0_issuer },
        { name = "AUTH0_AUDIENCE", value = var.auth0_audience },
        { name = "AUTH0_CLAIMS_NAMESPACE", value = var.auth0_claims_namespace },
        { name = "AUTH0_MANAGEMENT_DOMAIN", value = var.auth0_management_domain },
        { name = "ADMIN_EMAILS", value = var.admin_emails },
        { name = "POSTHOG_HOST", value = var.posthog_host },
      ]

      secrets = [
        {
          name      = "DB_PASSWORD"
          valueFrom = "${var.db_secret_arn}:password::"
        },
        {
          name      = "AUTH0_M2M_CLIENT_ID"
          valueFrom = "${var.auth0_m2m_secret_arn}:client_id::"
        },
        {
          name      = "AUTH0_M2M_CLIENT_SECRET"
          valueFrom = "${var.auth0_m2m_secret_arn}:client_secret::"
        },
        {
          name      = "POSTHOG_API_KEY"
          valueFrom = var.posthog_secret_arn
        },
      ]

      logConfiguration = {
        logDriver = "awslogs"
        options = {
          "awslogs-group"         = aws_cloudwatch_log_group.main.name
          "awslogs-region"        = data.aws_region.current.region
          "awslogs-stream-prefix" = var.service_name
        }
      }
    }
  ])

  tags = {
    Name = local.service_prefix
  }

  lifecycle {
    precondition {
      condition     = contains(lookup(local.fargate_memory_mib, tostring(var.cpu), []), var.memory)
      error_message = "memory ${var.memory} MiB is not valid for ${var.cpu} CPU units on Fargate. Valid memory: ${join(", ", lookup(local.fargate_memory_mib, tostring(var.cpu), []))}."
    }
  }
}
