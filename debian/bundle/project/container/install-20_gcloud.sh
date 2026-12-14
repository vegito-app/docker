#!/bin/bash

set -euo pipefail
trap 'echo "Exited with code $?."' EXIT

mkdir -p "${HOME}/.bashrc.d"

cat <<'EOF' > ~/.bashrc.d/20-gcloud.sh
gcloud-status() {
    echo "========== GCLOUD CLI =========="
    gcloud auth list

    echo
    echo "========== PROJECT =========="
    gcloud config get-value project

    echo
    echo "========== CLI IMPERSONATION =========="
    gcloud config get-value auth/impersonate_service_account

    echo
    echo "========== ADC PATH =========="
    echo "${GOOGLE_APPLICATION_CREDENTIALS:-Default discovery}"

    echo
    echo "========== ADC IDENTITY =========="
    gcloud-adc-status
}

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

# GCloud configuration.
alias gcinfo='gcloud info'
alias gcconfig='gcloud config list'
alias gcproject='gcloud config get-value project'
alias gcaccounts='gcloud auth list'
alias gcservices='gcloud services list --enabled'

# GCloud CLI authentication.
alias gclogin='gcloud auth login --no-launch-browser'
alias gcimp='gcloud-impersonate'
alias gcunimp='gcloud-impersonate-unset'

# Application Default Credentials.
alias gcal='gcloud-adc-login'
alias gcas='gcloud-adc-status'
alias gcac='gcloud-adc-check'
alias gcar='gcloud auth application-default revoke'

alias gcs='gcloud-status'

alias gcadc='gcloud-with-adc'
EOF