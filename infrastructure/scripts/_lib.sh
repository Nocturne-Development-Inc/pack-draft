#!/usr/bin/env bash
# Shared helpers for infrastructure scripts. Source this file; do not run it.

set -euo pipefail

INFRA_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
ENV_FILE="${INFRA_ROOT}/.env"
AUTH0_ENV_FILE="${INFRA_ROOT}/auth0/.env"

load_env() {
  if [[ ! -f "${ENV_FILE}" ]]; then
    echo "Missing ${ENV_FILE}." >&2
    echo "Copy infrastructure/.env.example to infrastructure/.env and fill it in." >&2
    exit 1
  fi

  set -a
  # shellcheck disable=SC1090
  source "${ENV_FILE}"
  set +a
}

load_auth0_env() {
  if [[ ! -f "${AUTH0_ENV_FILE}" ]]; then
    echo "Missing ${AUTH0_ENV_FILE}." >&2
    echo "Copy infrastructure/auth0/.env.example to infrastructure/auth0/.env and fill it in." >&2
    exit 1
  fi

  set -a
  # shellcheck disable=SC1090
  source "${AUTH0_ENV_FILE}"
  set +a
}

require_terraform() {
  if ! command -v terraform >/dev/null 2>&1; then
    echo "terraform not found on PATH. Install Terraform ${REQUIRED_TF_VERSION:-1.17.2}+ (see infrastructure/README.md)." >&2
    exit 1
  fi

  local version
  version="$(terraform version -json 2>/dev/null | sed -n 's/.*"terraform_version"[[:space:]]*:[[:space:]]*"\([^"]*\)".*/\1/p' | head -n1)"
  if [[ -z "${version}" ]]; then
    version="$(terraform version | head -n1 | awk '{print $2}' | sed 's/^v//')"
  fi

  REQUIRED_TF_VERSION="$(tr -d '[:space:]' < "${INFRA_ROOT}/.terraform-version")"
  if [[ "$(printf '%s\n' "${REQUIRED_TF_VERSION}" "${version}" | sort -V | head -n1)" != "${REQUIRED_TF_VERSION}" ]]; then
    echo "Terraform ${version} is older than required ${REQUIRED_TF_VERSION}." >&2
    exit 1
  fi
}

env_dir() {
  local name="${TF_ENV:-development}"
  local dir="${INFRA_ROOT}/environments/${name}"
  if [[ ! -d "${dir}" ]]; then
    echo "Unknown TF_ENV=${name}. Expected a folder under infrastructure/environments/." >&2
    exit 1
  fi
  printf '%s' "${dir}"
}

# Local-only roots (bootstrap, deployer), one folder per TF_ENV / AWS project.
# Never used by CI env scripts.
local_root_dir() {
  local name="$1"
  local env="${TF_ENV:-development}"
  local dir="${INFRA_ROOT}/${name}/${env}"
  if [[ ! -d "${dir}" ]]; then
    echo "Missing ${dir}. Expected ${name}/<env> for TF_ENV=${env}." >&2
    exit 1
  fi
  printf '%s' "${dir}"
}

cd_env() {
  cd "$(env_dir)"
}

cd_local_root() {
  cd "$(local_root_dir "$1")"
}

auth0_env_dir() {
  local name="${TF_ENV:-development}"
  local dir="${INFRA_ROOT}/auth0/${name}"
  if [[ ! -d "${dir}" ]]; then
    echo "Unknown TF_ENV=${name}. Expected a folder under infrastructure/auth0/." >&2
    exit 1
  fi
  printf '%s' "${dir}"
}

cd_auth0_env() {
  cd "$(auth0_env_dir)"
}

require_tfvars() {
  if [[ ! -f terraform.tfvars ]]; then
    echo "Missing $(pwd)/terraform.tfvars." >&2
    exit 1
  fi
}

tf_env_name() {
  printf '%s' "${TF_ENV:-development}"
}

# Project name for resource naming. Prefer PROJECT_NAME, else env terraform.tfvars, else pack-draft.
project_name() {
  if [[ -n "${PROJECT_NAME:-}" ]]; then
    printf '%s' "${PROJECT_NAME}"
    return
  fi
  local tfvars
  tfvars="$(env_dir)/terraform.tfvars"
  if [[ -f "${tfvars}" ]]; then
    local value
    value="$(sed -n 's/^[[:space:]]*project_name[[:space:]]*=[[:space:]]*"\([^"]*\)".*/\1/p' "${tfvars}" | head -n1)"
    if [[ -n "${value}" ]]; then
      printf '%s' "${value}"
      return
    fi
  fi
  printf '%s' "pack-draft"
}

name_prefix() {
  printf '%s-%s' "$(project_name)" "$(tf_env_name)"
}

refuse_production_destroy() {
  if [[ "$(tf_env_name)" == "production" && "${ALLOW_PRODUCTION_DESTROY:-}" != "1" ]]; then
    echo "Refusing TF_ENV=production destroy. Set ALLOW_PRODUCTION_DESTROY=1 to override." >&2
    exit 1
  fi
}

# Prompt the operator to type the environment name. Exits on mismatch.
confirm_typed_env() {
  local label="${1:-Type the environment name to continue}"
  local expected
  expected="$(tf_env_name)"
  local typed
  printf '%s [%s]: ' "${label}" "${expected}" >/dev/tty
  read -r typed </dev/tty
  if [[ "${typed}" != "${expected}" ]]; then
    echo "Confirmation failed (expected '${expected}', got '${typed}')." >&2
    exit 1
  fi
}

require_aws_cli() {
  if ! command -v aws >/dev/null 2>&1; then
    echo "aws CLI not found on PATH." >&2
    exit 1
  fi
}
