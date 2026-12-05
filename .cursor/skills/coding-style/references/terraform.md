# Terraform (coding style)

Repo layout and workflow live in [infrastructure/STYLE.md](../../../../infrastructure/STYLE.md). Run `pnpm infra:fmt` before committing; `pnpm infra:lint` must pass.

## Modules

If the same blocks of resources are defined in more than one place and only the parameters differ, put them in a reusable module.

A module is also the right way to group related resources when that makes the caller easier to read.

## Validation

Add `validation` when a bad value would fail later in a confusing way. Do not regex-check account IDs or ARNs. IAM already rejects those.

Required variables come first, then variables with a default. Each variable has `description` and `type`.

## Shape

- Run `terraform fmt` before committing (or `pnpm infra:fmt` from the repo root).
- Resource, data, variable, and module names are `snake_case`.
- Resource names describe the role, not the type. Do not use placeholders (`this`, `resource`, `default`). Prefer the role (`db`, `writer`, `endpoints`) or `main` for the primary resource of that kind. Full naming rules: [infrastructure/STYLE.md](../../../../infrastructure/STYLE.md).
- `data` is for something that already exists. `resource` is for something Terraform creates.
- Prefer `aws_iam_policy_document` over inline JSON. Compose documents with `source_policy_documents` when one role would otherwise collect many policies.
- Use `depends_on` only when Terraform cannot see the dependency.