#!/bin/bash

set -euo pipefail
trap 'echo "Exited with code $?."' EXIT

mkdir -p "${HOME}/.bashrc.d"

cat <<'EOF' > ~/.bashrc.d/20-gcloud.sh
gcloud-user-sub() (
    set -euo pipefail

    if [ "$#" -ne 1 ] || [ -z "$1" ]; then
        echo "Usage: gcloud-user-sub <google-account-email>" >&2
        return 2
    fi

    local account="$1"
    local config_dir
    config_dir="$(mktemp -d)"
    trap 'rm -rf -- "$config_dir"' EXIT

    export CLOUDSDK_CONFIG="$config_dir"
    unset CLOUDSDK_AUTH_ACCESS_TOKEN CLOUDSDK_AUTH_CREDENTIAL_FILE_OVERRIDE
    unset CLOUDSDK_AUTH_IMPERSONATE_SERVICE_ACCOUNT CLOUDSDK_CORE_ACCOUNT
    unset GOOGLE_APPLICATION_CREDENTIALS

    gcloud auth login "$account" --no-launch-browser >&2

    gcloud auth print-identity-token --account="$account" |
        python3 -c '
import sys
import json
import base64

parts = sys.stdin.read().strip().split(".")
if len(parts) != 3:
    sys.exit("Invalid or missing Google ID token")

payload = parts[1]
payload += "=" * (-len(payload) % 4)
claims = json.loads(base64.urlsafe_b64decode(payload))

if claims.get("email", "").casefold() != sys.argv[1].casefold():
    sys.exit("Google account email does not match the requested account")
if not claims.get("sub"):
    sys.exit("Missing Google subject")

print(json.dumps({
    "sub": claims["sub"],
    "email": claims.get("email"),
    "email_verified": claims.get("email_verified")
}, indent=2))
' "$account"
)

gcloud-adc-status() {
    local file

    file="${GOOGLE_APPLICATION_CREDENTIALS:-${CLOUDSDK_CONFIG:-$HOME/.config/gcloud}/application_default_credentials.json}"

    if [[ ! -r "$file" ]]; then
        echo "No readable ADC file found." >&2
        return 1
    fi

    jq '{
        type,
        quota_project_id,
        client_email,
        service_account_impersonation_url
    }' "$file"
}

gcloud-adc-check() {
    gcloud auth application-default print-access-token \
        > /dev/null || return 1

    echo "ADC authentication OK"
}

gcloud-impersonate() {
    local account="${1:?Service account required}"

    gcloud config set auth/impersonate_service_account "$account"
}

gcloud-impersonate-unset() {
    gcloud config unset auth/impersonate_service_account
}
EOF