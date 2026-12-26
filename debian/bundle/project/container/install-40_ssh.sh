#!/bin/bash

set -euo pipefail

local_container_cache="${CONTAINER_CACHE:-${LOCAL_WORKSPACE:-${PWD}}/.containers/project}"

SSH_DIR="${HOME}/.ssh"
SSH_PERSISTENT_DIR="${local_container_cache}/ssh"

fail() { echo "SSH persistence: $*" >&2; exit 1; }

umask 077
mkdir -p "$SSH_PERSISTENT_DIR"
SSH_PERSISTENT_DIR="$(realpath "$SSH_PERSISTENT_DIR")"
chmod 700 "$SSH_PERSISTENT_DIR"

if [[ "$SSH_DIR" -ef "$SSH_PERSISTENT_DIR" ]]; then
    echo "🔑 SSH persistent directory already mounted."
elif [[ -L "$SSH_DIR" ]]; then
    fail "Existing SSH symbolic link points elsewhere; not replacing it"
elif [[ -e "$SSH_DIR" && ! -d "$SSH_DIR" ]]; then
    fail "Existing SSH path is not a directory"
elif [[ -d "$SSH_DIR" ]]; then
    # Images and SSH clients may create ~/.ssh/known_hosts before this step.
    # Preserve the image's files and existing persistent identities. Never
    # overwrite an SSH key/configuration with a different value.
    while IFS= read -r -d '' source; do
        relative="${source#"$SSH_DIR"/}"
        target="$SSH_PERSISTENT_DIR/$relative"
        if [[ -d "$source" && ! -L "$source" ]]; then
            [[ ! -e "$target" || ( -d "$target" && ! -L "$target" ) ]] ||
                fail "Conflicting SSH directory: $relative"
        elif [[ -e "$target" || -L "$target" ]]; then
            if [[ "$relative" == known_hosts && -f "$source" && -f "$target" && ! -L "$target" ]]; then
                : # Merge host entries after conflict checks.
            elif [[ -f "$source" && -f "$target" && ! -L "$source" && ! -L "$target" ]] &&
                 cmp -s "$source" "$target"; then
                :
            elif [[ -L "$source" && -L "$target" ]] &&
                 [[ "$(readlink "$source")" == "$(readlink "$target")" ]]; then
                :
            else
                fail "Conflicting SSH file: $relative (original directory preserved)"
            fi
        fi
    done < <(find "$SSH_DIR" -mindepth 1 -print0)

    while IFS= read -r -d '' source; do
        relative="${source#"$SSH_DIR"/}"
        target="$SSH_PERSISTENT_DIR/$relative"
        if [[ -d "$source" && ! -L "$source" ]]; then
            mkdir -p "$target"
        elif [[ "$relative" == known_hosts && -f "$target" && -f "$source" ]] &&
             ! cmp -s "$source" "$target"; then
            temp="$(mktemp "$SSH_PERSISTENT_DIR/.known_hosts.XXXXXXXX")"
            awk 'NF && !seen[$0]++' "$target" "$source" > "$temp"
            chmod 600 "$temp"
            mv -f "$temp" "$target"
        elif [[ ! -e "$target" && ! -L "$target" ]]; then
            cp -a -- "$source" "$target"
        fi
    done < <(find "$SSH_DIR" -mindepth 1 -print0)

    # Keep an original backup; no data is deleted during migration.
    backup="$(mktemp -d "$HOME/.ssh-migration.XXXXXXXX")"
    mv -T "$SSH_DIR" "$backup/original" ||
        fail "Cannot move existing SSH directory (possibly a bind mount)"
    if ! ln -sT "$SSH_PERSISTENT_DIR" "$SSH_DIR"; then
        mv -T "$backup/original" "$SSH_DIR" || true
        fail "Unable to link SSH persistence; backup remains in $backup"
    fi
    echo "🔑 SSH directory migrated. Original retained in $backup"
else
    ln -sT "$SSH_PERSISTENT_DIR" "$SSH_DIR"
fi

[[ "$SSH_DIR" -ef "$SSH_PERSISTENT_DIR" ]] ||
    fail "SSH persistence path does not resolve to the expected directory"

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
