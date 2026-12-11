project_name           = "pack-draft"
environment            = "development"
aws_region             = "us-west-2"
api_domain_name        = "packdraft-dev-api.nocturnedev.ca"
budget_limit_usd       = 150
budget_email           = "ali@nocturnedev.ca"
vpc_cidr               = "10.20.0.0/16"
nat_mode               = "none"
endpoint_az_count      = 1
protect_resources      = false
db_min_acu             = 0
db_max_acu             = 1
api_desired_count      = 1
api_min_capacity       = 1
api_max_capacity       = 1
enable_execute_command = true
container_insights     = "enabled"
log_retention_days     = 7

# todo
# Auth0 / PostHog (fill after Auth0 root apply and PostHog project setup)
auth0_issuer            = "https://dev-qdwj8jyuotscegz8.ca.auth0.com/"
auth0_audience          = "https://packdraft-dev-api.nocturnedev.ca"
auth0_claims_namespace  = "https://packdraft-dev-api.nocturnedev.ca/"
auth0_management_domain = "dev-qdwj8jyuotscegz8.ca.auth0.com"
admin_emails            = ""
posthog_host            = ""
