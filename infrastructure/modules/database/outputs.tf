output "endpoint" {
  description = "Writer endpoint hostname for the Aurora cluster."
  value       = aws_rds_cluster.main.endpoint
}

output "port" {
  description = "Port the cluster listens on."
  value       = aws_rds_cluster.main.port
}

output "database_name" {
  description = "Initial database name."
  value       = aws_rds_cluster.main.database_name
}

output "master_username" {
  description = "Master username for the cluster (DB_USER)."
  value       = aws_rds_cluster.main.master_username
}

output "master_user_secret_arn" {
  description = "Secrets Manager ARN for the managed master password."
  value       = aws_rds_cluster.main.master_user_secret[0].secret_arn
  sensitive   = true
}

output "cluster_resource_id" {
  description = "Cluster resource ID (cluster-XXXX). Use it in rds-db:connect policy ARNs to scope IAM login to one database user."
  value       = aws_rds_cluster.main.cluster_resource_id
}

output "security_group_id" {
  description = "Security group ID attached to the cluster."
  value       = aws_security_group.database.id
}
