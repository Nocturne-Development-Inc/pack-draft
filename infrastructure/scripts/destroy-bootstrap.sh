#!/usr/bin/env bash
# Destroy bootstrap/$TF_ENV (state bucket). Env stack must already be empty.
# Local AWS profile only. Never run from CI.

set -euo pipefail
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
# shellcheck source=_lib.sh
source "${SCRIPT_DIR}/_lib.sh"

load_env
require_terraform
require_aws_cli
refuse_production_destroy

ENV_NAME="$(tf_env_name)"
REGION="${AWS_REGION:-us-west-2}"

echo "==> destroy-bootstrap ${ENV_NAME}"
confirm_typed_env "Type the environment name to destroy bootstrap"

echo "==> check environments/${ENV_NAME} state is empty"
cd_env
terraform init -input=false
STATE_LIST="$(terraform state list 2>/dev/null || true)"
if [[ -n "${STATE_LIST}" ]]; then
  echo "environments/${ENV_NAME} still has resources in state. Run pnpm infra:destroy first." >&2
  echo "${STATE_LIST}" >&2
  exit 1
fi

cd_local_root bootstrap
require_tfvars

BACKEND_FILE="backend.tf"
BACKEND_BACKUP="backend.tf.s3.bak"
LOCAL_STATE="bootstrap.tfstate"
PLAN_FILE="${PLAN_FILE:-tfdestroy}"

echo "==> terraform init (S3 backend)"
terraform init -input=false

BUCKET="$(terraform output -raw state_bucket_name 2>/dev/null || true)"
if [[ -z "${BUCKET}" ]]; then
  ACCOUNT="$(aws sts get-caller-identity --query Account --output text --region "${REGION}")"
  BUCKET="$(name_prefix)-terraform-state-${ACCOUNT}"
fi

echo "==> pull bootstrap state to ${LOCAL_STATE}"
terraform state pull >"${LOCAL_STATE}"
if [[ ! -s "${LOCAL_STATE}" ]]; then
  echo "Pulled state file is empty; aborting." >&2
  exit 1
fi

echo "==> switch backend to local (${LOCAL_STATE})"
if [[ -f "${BACKEND_FILE}" ]]; then
  cp "${BACKEND_FILE}" "${BACKEND_BACKUP}"
fi
cat >"${BACKEND_FILE}" <<EOF
terraform {
  backend "local" {
    path = "${LOCAL_STATE}"
  }
}
EOF
terraform init -reconfigure -input=false

echo "==> empty all versions of s3://${BUCKET}"
while true; do
  LIST_JSON="$(aws s3api list-object-versions --bucket "${BUCKET}" --region "${REGION}" --output json 2>/dev/null || echo '{}')"
  DELETE_JSON="$(
    printf '%s' "${LIST_JSON}" | python3 -c '
import json, sys
data = json.load(sys.stdin)
objs = []
for v in data.get("Versions") or []:
    objs.append({"Key": v["Key"], "VersionId": v["VersionId"]})
for m in data.get("DeleteMarkers") or []:
    objs.append({"Key": m["Key"], "VersionId": m["VersionId"]})
batch = objs[:1000]
json.dump({"Objects": batch, "Quiet": True}, sys.stdout)
'
  )"
  COUNT="$(printf '%s' "${DELETE_JSON}" | python3 -c 'import json,sys; print(len(json.load(sys.stdin).get("Objects") or []))')"
  if [[ "${COUNT}" -eq 0 ]]; then
    break
  fi
  echo "  deleting ${COUNT} object versions/markers"
  printf '%s' "${DELETE_JSON}" | aws s3api delete-objects --bucket "${BUCKET}" --region "${REGION}" \
    --delete file:///dev/stdin >/dev/null
done

echo "==> terraform plan -destroy"
terraform plan -input=false -destroy -out="${PLAN_FILE}"
terraform show "${PLAN_FILE}"

confirm_typed_env "Type the environment name again to apply bootstrap destroy"

echo "==> terraform apply ${PLAN_FILE}"
terraform apply -input=false "${PLAN_FILE}"

if [[ -f "${BACKEND_BACKUP}" ]]; then
  mv "${BACKEND_BACKUP}" "${BACKEND_FILE}"
  echo "==> restored ${BACKEND_FILE} from backup (update bucket name after next bootstrap)"
fi

echo ""
echo "Bootstrap destroyed. Still present (by design):"
echo "  - ACM validation CNAME at your DNS host (if you have not removed it)"
echo "  - GitHub Environments, repository variables, and OIDC trust settings"
echo "  - deployer/${ENV_NAME} stack (OIDC provider, GHA roles, permissions boundary)"
echo "Re-run bootstrap, then deployer, then environments when you rebuild."
echo ""
echo "infra destroy-bootstrap: ok"
