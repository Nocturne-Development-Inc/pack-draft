output "vpc_id" {
  description = "ID of the VPC."
  value       = aws_vpc.main.id
}

output "vpc_cidr_block" {
  description = "IPv4 CIDR of the VPC."
  value       = aws_vpc.main.cidr_block
}

output "public_subnet_ids" {
  description = "Public subnet IDs, sorted by Availability Zone."
  value       = [for az in sort(keys(aws_subnet.public)) : aws_subnet.public[az].id]
}

output "private_subnet_ids" {
  description = "Private subnet IDs, sorted by Availability Zone."
  value       = [for az in sort(keys(aws_subnet.private)) : aws_subnet.private[az].id]
}

output "isolated_subnet_ids" {
  description = "Isolated subnet IDs, sorted by Availability Zone."
  value       = [for az in sort(keys(aws_subnet.isolated)) : aws_subnet.isolated[az].id]
}

output "flow_log_group_name" {
  description = "CloudWatch Logs group that receives VPC flow logs."
  value       = aws_cloudwatch_log_group.flow_logs.name
}

output "endpoint_security_group_id" {
  description = "Security group ID attached to interface VPC endpoints."
  value       = aws_security_group.endpoints.id
}
