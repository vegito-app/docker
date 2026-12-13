#!/bin/bash

set -euo pipefail

mkdir -p "${HOME}/.bashrc.d"

cat <<'EOF' > "${HOME}/.bashrc.d/30-vault.sh"

# ============================================================
# Vault — Interactive shell configuration
#
# Vault helpers are distributed as standalone executables
# in /usr/local/bin.
#
# This file contains optional aliases and shell-specific
# functions for interactive usage.
# ============================================================

# Authentication

alias vlogin='vault-login-oidc'
alias vapprole='vault-login-approle'
alias vlogout='vault-logout'

# Identity and status

alias vwhoami='vault-whoami'
alias vstatus='vault status'
alias vuser='vault-user-name'

# Personal secrets

alias vls='vault-user-secrets'
alias vget='vault-user-get'
alias vput='vault-user-put'
alias vcap='vault-user-capabilities'

# AppRole administration (read-only)

alias vroles='vault-admin-approle-list'

# ============================================================
# Shell-specific functions
# ============================================================

# Revoke the current token and clear the parent shell variable.
vault-logout() {
    command vault-logout "$@" && unset VAULT_TOKEN
}

# ============================================================
# Custom aliases
#
# Add additional interactive aliases below.
#
# Example:
# alias vagents='vault kv list -mount=secret admin/agents'
# ============================================================

EOF