#!/usr/bin/env bash
# Read-only check: tagged Project+Environment resources left after env destroy.
# Allows known bootstrap/deployer leftovers. Exit non-zero if anything else remains.

set -euo pipefail
# shellcheck source=_lib.sh
source "$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)/_lib.sh"

load_env
require_aws_cli

PROJECT="$(project_name)"
ENV_NAME="$(tf_env_name)"
PREFIX="$(name_prefix)"
REGION="${AWS_REGION:-us-west-2}"

echo "==> verify-teardown Project=${PROJECT} Environment=${ENV_NAME}"

ARN_LIST="$(
  aws resourcegroupstaggingapi get-resources \
    --region "${REGION}" \
    --tag-filters "Key=Project,Values=${PROJECT}" "Key=Environment,Values=${ENV_NAME}" \
    --query 'ResourceTagMappingList[].ResourceARN' \
    --output text 2>/dev/null || true
)"

is_allowed_leftover() {
  local arn="$1"
  case "${arn}" in
    "arn:aws:s3:::${PREFIX}-terraform-state-"*) return 0 ;;
    *":role/pack-draft/${PREFIX}-gha-terraform"|*":role/${PREFIX}-gha-terraform") return 0 ;;
    *":role/pack-draft/${PREFIX}-gha-plan"|*":role/${PREFIX}-gha-plan") return 0 ;;
    *":policy/pack-draft/${PREFIX}-permissions-boundary"|*":policy/${PREFIX}-permissions-boundary") return 0 ;;
    *":oidc-provider/token.actions.githubusercontent.com") return 0 ;;
  esac
  return 1
}

REMAINING=""
# shellcheck disable=SC2086
for arn in ${ARN_LIST}; do
  [[ -z "${arn}" || "${arn}" == "None" ]] && continue
  if is_allowed_leftover "${arn}"; then
    echo "  allow ${arn}"
    continue
  fi
  REMAINING="${REMAINING}${arn}"$'\n'
done

if [[ -z "${REMAINING}" ]]; then
  echo "verify-teardown: ok (no unexpected resources)"
  exit 0
fi

echo "verify-teardown: unexpected resources still tagged Project=${PROJECT} Environment=${ENV_NAME}:" >&2
printf '%s' "${REMAINING}" >&2
exit 1
