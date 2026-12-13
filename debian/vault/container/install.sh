
#!/bin/bash

set -euo pipefail

# Persistent Vault configuration and token storage.
local_container_cache="${VAULT_CONTAINER_CACHE:-${CONTAINER_CACHE:-${LOCAL_WORKSPACE:-${PWD}}/.containers}/vault}"

umask 077

mkdir -p "$local_container_cache"
chmod 700 "$local_container_cache"

VAULT_CONFIG="${HOME}/.vault"

# Do not overwrite an existing Vault CLI configuration.
if [[ ! -e "$VAULT_CONFIG" && ! -L "$VAULT_CONFIG" ]]; then
    cat <<EOF > "$VAULT_CONFIG"
token_helper = "/usr/local/bin/vault-token-helper"
EOF
fi

chmod 600 "$VAULT_CONFIG"

# Expose the persistent directory to the token helper,
# independently of interactive shell initialization.
mkdir -p "${HOME}/.config/vault"

printf '%s\n' "$local_container_cache" \
    > "${HOME}/.config/vault/token-directory"

chmod 600 "${HOME}/.config/vault/token-directory"

# Optional interactive aliases.
vault-container-install-30_vault.sh
