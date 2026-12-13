#!/bin/bash

set -euo pipefail

if [[ "${VAULT_CONTAINER_INSTALL:-false}" == "true" ]]; then
    vault-container-install.sh
fi

if [[ -x /usr/local/bin/project-container-entrypoint.sh ]]; then
    exec /usr/local/bin/project-container-entrypoint.sh "$@"
else
    exec /usr/local/bin/debian-entrypoint.sh "$@"
fi