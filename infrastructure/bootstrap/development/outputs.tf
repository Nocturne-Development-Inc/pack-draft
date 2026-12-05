output "state_bucket_name" {
  description = "S3 bucket that holds Terraform state and lockfiles."
  value       = aws_s3_bucket.terraform_state.id
}
