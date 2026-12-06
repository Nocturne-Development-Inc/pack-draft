output "alb_dns_name" {
  description = "DNS name of the API Application Load Balancer. Point the API hostname CNAME at this value."
  value       = aws_lb.api.dns_name
}

output "alb_arn" {
  description = "ARN of the API Application Load Balancer."
  value       = aws_lb.api.arn
}

output "cluster_name" {
  description = "Name of the ECS cluster."
  value       = aws_ecs_cluster.main.name
}

output "cluster_arn" {
  description = "ARN of the ECS cluster."
  value       = aws_ecs_cluster.main.arn
}

output "service_name" {
  description = "Name of the API ECS service."
  value       = aws_ecs_service.api.name
}

output "task_family" {
  description = "Task definition family for the API."
  value       = aws_ecs_task_definition.api.family
}

output "deploy_role_arn" {
  description = "IAM role ARN assumed by GitHub Actions to push images and update the service."
  value       = aws_iam_role.deploy.arn
}

output "execution_role_arn" {
  description = "ECS task execution role ARN."
  value       = aws_iam_role.execution.arn
}

output "task_role_arn" {
  description = "ECS task role ARN."
  value       = aws_iam_role.task.arn
}
