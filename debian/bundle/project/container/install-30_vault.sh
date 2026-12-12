#!/bin/bash

set -euo pipefail
trap 'echo "Exited with code $?."' EXIT


cat <<'EOF' > ~/.bashrc.d/30-vault.sh
# Authenticate using an OIDC backend.
vault-login-oidc() (
    set -euo pipefail

    unset VAULT_TOKEN

    vault login \
        -method=oidc \
        -path="${VAULT_OIDC_PATH:-google}" \
        role="${VAULT_OIDC_ROLE:-vegito-users}" \
        listenaddress=0.0.0.0 \
        skip_browser=true
)

# Display the current Vault identity without exposing the token.
vault-whoami() (
    set -euo pipefail

    vault token lookup -format=json |
        jq '.data | {
            entity_id,
            display_name,
            policies,
            identity_policies,
            ttl,
            renewable,
            path
        }'
)

# Retrieve the Google subject associated with the current OIDC token.
vault-user-sub() (
    set -euo pipefail

    vault token lookup -format=json |
        jq -er '
            .data.display_name
            | select(startswith("google-"))
            | ltrimstr("google-")
        '
)

# Retrieve the canonical Vault entity name.
vault-user-name() (
    set -euo pipefail

    local entity_id

    entity_id="$(
        vault token lookup -format=json |
            jq -er ".data.entity_id"
    )"

    vault read -format=json "identity/entity/id/$entity_id" |
        jq -er '.data.name'
)

# List personal secrets.
vault-user-secrets() (
    set -euo pipefail

    local username
    username="$(vault-user-name)"

    vault kv list \
        -mount="${VAULT_USER_SECRET_MOUNT:-secret}" \
        "users/$username"
)

# Read a personal secret.
vault-user-get() (
    set -euo pipefail

    if [ "$#" -ne 1 ]; then
        echo "Usage: vault-user-get <secret>" >&2
        return 2
    fi

    local username
    username="$(vault-user-name)"

    vault kv get \
        -mount="${VAULT_USER_SECRET_MOUNT:-secret}" \
        "users/$username/$1"
)

# Write a personal secret.
vault-user-put() (
    set -euo pipefail

    if [ "$#" -lt 2 ]; then
        echo "Usage: vault-user-put <secret> <key=value>..." >&2
        return 2
    fi

    local username
    local secret="$1"

    shift
    username="$(vault-user-name)"

    vault kv put \
        -mount="${VAULT_USER_SECRET_MOUNT:-secret}" \
        "users/$username/$secret" "$@"
)

# Display capabilities for a Vault API path.
vault-user-capabilities() (
    set -euo pipefail

    if [ "$#" -ne 1 ]; then
        echo "Usage: vault-user-capabilities <api-path>" >&2
        return 2
    fi

    vault token capabilities "$1"
)

# Authenticate using AppRole credentials from the environment.
vault-login-approle() (
    set -euo pipefail

    : "${VAULT_ROLE_ID:?VAULT_ROLE_ID is required}"
    : "${VAULT_SECRET_ID:?VAULT_SECRET_ID is required}"

    unset VAULT_TOKEN

    printf '%s' "$VAULT_SECRET_ID" |
        vault login \
            -no-print \
            -method=approle \
            -path="${VAULT_APPROLE_PATH:-approle}" \
            role_id="$VAULT_ROLE_ID" \
            secret_id=-
)

# Revoke the current token.
vault-logout() {
    vault token revoke -self || return
    unset VAULT_TOKEN
}

EOF

cat <<'EOF' > ~/.bashrc.d/31-vault-admin.sh

# List configured AppRoles.
vault-admin-approle-list() (
    set -euo pipefail

    vault list auth/approle/role
)

# Retrieve the RoleID associated with an AppRole.
vault-admin-approle-role-id() (
    set -euo pipefail

    local role="${1:?Usage: vault-admin-approle-role-id <role>}"

    vault read \
        -field=role_id \
        "auth/approle/role/$role/role-id"
)

# Generate a new SecretID explicitly.
vault-admin-approle-secret-id-create() (
    set -euo pipefail

    local role="${1:?Usage: vault-admin-approle-secret-id-create <role>}"

    vault write \
        -f \
        "auth/approle/role/$role/secret-id"
)

# Inspect an existing SecretID without displaying it.
vault-admin-approle-secret-id-lookup() (
    set -euo pipefail

    local role="${1:?Usage: vault-admin-approle-secret-id-lookup <role>}"
    local secret_id

    read -rs -p "SecretID: " secret_id
    echo >&2

    printf '%s' "$secret_id" |
        vault write \
            "auth/approle/role/$role/secret-id/lookup" \
            secret_id=-
)

# List SecretID accessors associated with an AppRole.
vault-admin-approle-secret-id-list() (
    set -euo pipefail

    local role="${1:?Usage: vault-admin-approle-secret-id-list <role>}"

    vault list \
        "auth/approle/role/$role/secret-id"
)

# Revoke a SecretID using its accessor.
vault-admin-approle-secret-id-revoke() (
    set -euo pipefail

    if [ "$#" -ne 2 ]; then
        echo "Usage: vault-admin-approle-secret-id-revoke <role> <accessor>" >&2
        return 2
    fi

    vault write \
        "auth/approle/role/$1/secret-id-accessor/destroy" \
        secret_id_accessor="$2"
)

# Store existing AppRole credentials in the administrative KV.
# This function never generates a new SecretID.
vault-admin-agent-credentials-store() (
    set -euo pipefail

    local agent="${1:?Usage: vault-admin-agent-credentials-store <agent>}"

    if [[ ! "$agent" =~ ^[a-z0-9-]+$ ]]; then
        echo "Invalid agent name" >&2
        return 2
    fi

    local role_id
    local secret_id
    local secret_id_accessor

    role_id="$(
        vault-admin-approle-role-id "$agent"
    )"

    read -rs -p "Existing SecretID for $agent: " secret_id
    echo >&2

    secret_id_accessor="$(
        printf '%s' "$secret_id" |
            vault write \
                -field=secret_id_accessor \
                "auth/approle/role/$agent/secret-id/lookup" \
                secret_id=-
    )"

    printf '%s' "$secret_id" |
        vault kv put \
            -mount=secret \
            -cas=0 \
            "admin/agents/$agent/approle" \
            role_id="$role_id" \
            secret_id=- \
            secret_id_accessor="$secret_id_accessor"

    echo "Credentials stored for $agent"
)

# Replace existing administrative AppRole credentials.
# This function never generates or revokes a SecretID.
vault-admin-agent-credentials-update() (
    set -euo pipefail

    local agent="${1:?Usage: vault-admin-agent-credentials-update <agent>}"

    if [[ ! "$agent" =~ ^[a-z0-9-]+$ ]]; then
        echo "Invalid agent name" >&2
        return 2
    fi

    local path="admin/agents/$agent/approle"

    local role_id
    local secret_id
    local secret_id_accessor
    local previous_accessor
    local current_version
    local current_metadata

    current_metadata="$(
        vault kv get \
            -mount=secret \
            -format=json \
            "$path" |
            jq -e '{
                version: .data.metadata.version,
                accessor: .data.data.secret_id_accessor
            }'
    )"

    current_version="$(
        jq -er '.version' <<< "$current_metadata"
    )"

    previous_accessor="$(
        jq -er '.accessor' <<< "$current_metadata"
    )"

    role_id="$(
        vault-admin-approle-role-id "$agent"
    )"

    read -rs -p "New SecretID for $agent: " secret_id
    echo >&2

    secret_id_accessor="$(
        printf '%s' "$secret_id" |
            vault write \
                -field=secret_id_accessor \
                "auth/approle/role/$agent/secret-id/lookup" \
                secret_id=-
    )"

    if [[ "$previous_accessor" == "$secret_id_accessor" ]]; then
        echo "The SecretID is already registered" >&2
        return 1
    fi

    printf '%s' "$secret_id" |
        vault kv put \
            -mount=secret \
            -cas="$current_version" \
            "$path" \
            role_id="$role_id" \
            secret_id=- \
            secret_id_accessor="$secret_id_accessor"

    echo "Credentials updated for $agent"
    echo "Previous accessor: $previous_accessor"
    echo "Current accessor:  $secret_id_accessor"
)

# Inspect a SecretID using its accessor.
vault-admin-approle-secret-id-accessor-lookup() (
    set -euo pipefail

    if [ "$#" -ne 2 ]; then
        echo "Usage: vault-admin-approle-secret-id-accessor-lookup <role> <accessor>" >&2
        return 2
    fi

    vault write \
        "auth/approle/role/$1/secret-id-accessor/lookup" \
        secret_id_accessor="$2"
)

# Display administrative credential metadata without
# exposing the RoleID or SecretID.
vault-admin-agent-credentials-status() (
    set -euo pipefail

    local agent="${1:?Usage: vault-admin-agent-credentials-status <agent>}"

    vault kv get \
        -mount=secret \
        -format=json \
        "admin/agents/$agent/approle" |
        jq --arg agent "$agent" '{
            agent: $agent,
            version: .data.metadata.version,
            created_time: .data.metadata.created_time,
            role_id_present: (
                (.data.data.role_id // "") | length > 0
            ),
            secret_id_present: (
                (.data.data.secret_id // "") | length > 0
            ),
            secret_id_accessor: .data.data.secret_id_accessor
        }'
)

# Generate and register new AppRole credentials.
# Previous SecretIDs are never revoked automatically.
vault-admin-agent-credentials-rotate() (
    set -euo pipefail

    local agent="${1:?Usage: vault-admin-agent-credentials-rotate <agent>}"

    if [[ ! "$agent" =~ ^[a-z0-9-]+$ ]]; then
        echo "Invalid agent name" >&2
        return 2
    fi

    local path="admin/agents/$agent/approle"

    local current_metadata
    local current_version
    local previous_accessor
    local role_id
    local credentials
    local secret_id
    local secret_id_accessor

    current_metadata="$(
        vault kv get \
            -mount=secret \
            -format=json \
            "$path" |
            jq -e '{
                version: .data.metadata.version,
                accessor: .data.data.secret_id_accessor
            }'
    )"

    current_version="$(
        jq -er '.version' <<< "$current_metadata"
    )"

    previous_accessor="$(
        jq -er '.accessor' <<< "$current_metadata"
    )"

    role_id="$(
        vault-admin-approle-role-id "$agent"
    )"

    credentials="$(
        vault write \
            -format=json \
            -f \
            "auth/approle/role/$agent/secret-id"
    )"

    secret_id="$(
        jq -er '.data.secret_id' <<< "$credentials"
    )"

    secret_id_accessor="$(
        jq -er '.data.secret_id_accessor' <<< "$credentials"
    )"

    if ! printf '%s' "$secret_id" |
        vault kv put \
            -mount=secret \
            -cas="$current_version" \
            "$path" \
            role_id="$role_id" \
            secret_id=- \
            secret_id_accessor="$secret_id_accessor"
    then
        echo "Credential registration failed" >&2
        echo "Unregistered accessor: $secret_id_accessor" >&2
        echo "Inspect or revoke it manually" >&2
        return 1
    fi

    echo "Credentials rotated for $agent"
    echo "Previous accessor: $previous_accessor"
    echo "Current accessor:  $secret_id_accessor"
)
EOF
