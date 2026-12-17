#!/bin/bash

set -euo pipefail

local_container_cache="${CONTAINER_CACHE:-${LOCAL_WORKSPACE:-${PWD}}/.containers/project}"

SSH_DIR="${HOME}/.ssh"
SSH_PERSISTENT_DIR="${local_container_cache}/ssh"

umask 077

mkdir -p "${SSH_PERSISTENT_DIR}"

# Ensure an absolute path for the symbolic link.
SSH_PERSISTENT_DIR="$(realpath "${SSH_PERSISTENT_DIR}")"

chmod 700 "${SSH_PERSISTENT_DIR}"

# Handle an existing SSH directory.
if [[ ! -L "${SSH_DIR}" && -e "${SSH_DIR}" ]]; then

    if [[ -d "${SSH_DIR}" ]] &&
       rmdir "${SSH_DIR}" 2>/dev/null; then

        echo "Empty SSH directory removed."

    else

        echo "Existing SSH configuration requires migration." >&2
        echo "Source: ${SSH_DIR}" >&2
        echo "Destination: ${SSH_PERSISTENT_DIR}" >&2

        exit 1

    fi

fi

# Do not replace an existing bind mount.
if [[ "${SSH_DIR}" -ef "${SSH_PERSISTENT_DIR}" ]]; then

    echo "🔑 SSH persistent directory already mounted."

else
    # Refuse to replace an unexpected symbolic link.
    if [[ "$(readlink -f "${SSH_DIR}")" != "${SSH_PERSISTENT_DIR}" ]]; then

        echo "Existing SSH symbolic link points elsewhere." >&2
        exit 1

    fi

    ln -sfnT "${SSH_PERSISTENT_DIR}" "${SSH_DIR}"
fi


echo "🔑 SSH configuration persistence enabled"
echo "   ${SSH_DIR} -> ${SSH_PERSISTENT_DIR}"

mkdir -p "${HOME}/.bashrc.d"

cat <<'EOF' > "${HOME}/.bashrc.d/40-ssh.sh"
export SSH_AUTH_SOCK="${SSH_AUTH_SOCK:-${XDG_RUNTIME_DIR:-/run/user/$(id -u)}/ssh-agent.sock}"

# SSH identity management
alias sshkg='ssh-key-create'
alias sshkp='ssh-key-public'
alias sshks='ssh-key-status'
EOF