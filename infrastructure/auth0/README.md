# Auth0 Terraform

Manages the Auth0 tenant configuration (API resource server, native mobile app, connections, Actions, M2M app, and test users) and writes runtime credentials into AWS Secrets Manager.

## Bootstrap (Phase 0)

1. Create an Auth0 tenant for the environment.
2. Create a Machine-to-Machine application in Auth0 authorized for the Auth0 Management API with the scopes required by the Terraform provider.
3. Copy `infrastructure/auth0/.env.example` to `infrastructure/auth0/.env` and fill in `AUTH0_DOMAIN`, `AUTH0_CLIENT_ID`, and `AUTH0_CLIENT_SECRET`.
4. Store the same JSON (`{"domain":"...","client_id":"...","client_secret":"..."}`) in AWS Secrets Manager at `pack-draft/<env>/auth0-terraform`, then import the secret into this root:

```bash
aws secretsmanager create-secret \
  --profile development-pack-draft \
  --region us-west-2 \
  --name pack-draft/development/auth0-terraform \
  --description "JSON with domain, client_id, client_secret for the Auth0 Terraform provider. Value is set by hand." \
  --tags Key=Name,Value=pack-draft-development-auth0-terraform

terraform -chdir=infrastructure/auth0/development import \
  aws_secretsmanager_secret.auth0_terraform \
  "$(aws secretsmanager describe-secret --profile development-pack-draft --region us-west-2 --secret-id pack-draft/development/auth0-terraform --query ARN --output text)"
```

## Apply order

1. Apply `infrastructure/environments/<env>` first so the `pack-draft/<env>/auth0-m2m` secret container exists.
2. Fill in `infrastructure/auth0/<env>/terraform.tfvars`.
3. Run `pnpm infra:auth0:fmt`, `pnpm infra:auth0:validate`, `pnpm infra:auth0:plan`, and `pnpm infra:auth0:apply`.
4. Copy the outputs (`issuer`, `audience`, `native_client_id`) into `infrastructure/environments/<env>/terraform.tfvars` and apply the environment root so ECS receives the real Auth0 settings.

## PostHog secret

The PostHog API key is not managed by Terraform so it stays out of Terraform state. Set it directly in AWS Secrets Manager:

```bash
aws secretsmanager put-secret-value \
  --profile development-pack-draft \
  --region us-west-2 \
  --secret-id pack-draft/development/posthog \
  --secret-string '<your-posthog-api-key>'
```

## Values per environment

| Variable | Development | Staging (stub) | Production (stub) |
| --- | --- | --- | --- |
| `api_audience` | API identifier URI | TBD | TBD |
| `app_scheme` | Custom mobile URL scheme | TBD | TBD |
| `ios_bundle_id` | Optional until Apple dev account exists | TBD | TBD |
| `android_package` | Android application ID | TBD | TBD |
| `claims_namespace` | `https://packdraft-dev-api.nocturnedev.ca/` (must end with `/`) | TBD | TBD |
| `google_client_id` / `google_client_secret` | Blank until Google OAuth is configured | TBD | TBD |
| `apple_services_id` / `apple_team_id` / `apple_key_id` / `apple_private_key` | Blank until Apple Sign In is configured | TBD | TBD |
| `test_user_emails` | List of pre-verified test user emails | `[]` | `[]` |
