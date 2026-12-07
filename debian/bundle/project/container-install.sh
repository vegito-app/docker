#!/bin/bash

set -uo pipefail
trap "echo Exited with code $?." EXIT

# Use a local directory to persist container caches and configurations across container rebuilds.
# You can override the default location by setting the CONTAINER_CACHE environment variable.
# Example: export CONTAINER_CACHE=/path/to/your/local/cache
# If CONTAINER_CACHE is not set, it will default to $LOCAL_WORKSPACE/.containers
local_container_cache=${CONTAINER_CACHE:-${LOCAL_WORKSPACE:-${PWD}}/.containers/project}
mkdir -p $local_container_cache


# EMACS local configuration persistence
# This allows you to persist your emacs configuration across container rebuilds.
EMACS_DIR=${HOME}/.emacs.d
[ -d $EMACS_DIR ] && mv $EMACS_DIR ${EMACS_DIR}_back
mkdir -p ${local_container_cache}/emacs
ln -sfn ${local_container_cache}/emacs $EMACS_DIR

local_builder_image=europe-west1-docker.pkg.dev/moov-dev-439608/docker-repository-public/vegito-local:builder-latest

mkdir -p ~/.config
cat <<EOF >>  ~/.config/shell
# Aliases to use host tools from inside the container
# These aliases use docker to run the tools in a privileged container with access to the host filesystem and network.
# This allows you to use tools like htop, iftop, btop, etc. on the host system from inside the container.
# Make sure to replace ${local_builder_image} with the actual image name if it's different.
alias hi="docker run --rm -it --privileged -v /:/host --entrypoint bash --network=host ${local_builder_image} -c 'sudo chroot /host iftop -i eno1'"
alias hh="docker run --rm -it --privileged -v /:/host --entrypoint bash --network=host ${local_builder_image} -c 'sudo chroot /host htop'"
alias h="docker run --rm -it --privileged -v /:/host --entrypoint bash --network=host ${local_builder_image} -c 'sudo chroot /host htop'"
alias b="docker run --rm -it --privileged -v /:/host --entrypoint bash --network=host ${local_builder_image} -c 'sudo chroot /host btop'"
alias r='docker run --rm -it --privileged -v /:/host --entrypoint bash --network=host ${local_builder_image} -c "sudo chroot /host"'
alias gr="grep -RnI --color=auto --exclude-dir=.git --exclude-dir=node_modules --exclude-dir=vendor --exclude-dir=.containers --exclude-dir=build --exclude-dir=.dart_tool --exclude-dir=.terraform"
alias ggr="git grep -RnI --color=auto --exclude-dir=.git --exclude-dir=node_modules --exclude-dir=vendor --exclude-dir=.containers --exclude-dir=build --exclude-dir=.dart_tool --exclude-dir=.terraform"

# Aliases to use docker and lazydocker with the docker daemon of the host system
# These aliases forward the docker commands to the host's docker daemon via TCP.
# Make sure the host's docker daemon is configured to listen on TCP port 2376.
# You can set this up by adding the following to your host's /etc/docker/daemon.json:
# {
#   "hosts": ["unix:///var/run/docker.sock", "tcp://0.0.0.0:2376"]
# }
alias clarinet-docker='docker --host=tcp://localhost:2376'
alias clarinet-lazydocker='DOCKER_HOST=tcp://localhost:2376 lazydocker'

alias ll='ls -la'
alias l='ls -l'
alias la='ls -la'
alias lla='ls -la'
alias ls='ls --color=auto'
alias grep='grep --color=auto'
alias egrep='egrep --color=auto'
alias fgrep='fgrep --color=auto'
alias em='emacs -nw'
alias vi='vim'
alias vim='vim'
alias v='vim'
alias ld='lazydocker'
alias k='k9s'
alias pst='ps -eo pid,ppid,cmd --forest'

alias clean_appledouble='find . -name "._*" -delete'

export HISTSIZE=50000
export HISTFILESIZE=100000

# Function to expose a port from a container to the host machine
expose-port() {
  # Usage: expose-port <local_port> <container_name> <host_port> <container_port> <network>
  if [ \$# -ne 4 ]; then
    echo "Usage: expose-port <local_port> <container_name> <host_port> <container_port> <network>"
    return 1
  fi
  local LOCAL_PORT="\$1"
  local CONTAINER_NAME="\$2"
  local CONTAINER_PORT="\$3"
  local NETWORK="\$4"
  echo "Exposing \$CONTAINER_NAME:\$CONTAINER_PORT to localhost:\$LOCAL_PORT ..."
  docker run --rm -p \$LOCAL_PORT:\$LOCAL_PORT --network \$NETWORK alpine/socat \
    TCP-LISTEN:"\$LOCAL_PORT",fork,reuseaddr TCP:\$CONTAINER_NAME:"\$CONTAINER_PORT"
}
EOF

mkdir -p ~/.bashrc.d

cat <<EOF > ~/.bashrc.d/15-project.sh
if [ -f ~/.config/shell ]; then
    . ~/.config/shell
fi

# Developer-friendly aliases
alias k='kubectl'

alias tf='terraform'
alias tfi='terraform init'
alias tfp='terraform plan'
alias tfa='terraform apply'
alias tfd='terraform destroy'

alias k='kubectl'

alias kgp='kubectl get pods'
alias kgs='kubectl get svc'
alias kgd='kubectl get deploy'
alias kaf='kubectl apply -f'
alias kl='kubectl logs -f'
alias kctx='kubectl config current-context'
EOF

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
EOF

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

# Revoke the current token.
vault-logout() {
    vault token revoke -self || return
    unset VAULT_TOKEN
}

EOF

cat <<EOF >> ~/.zshrc
if [ -f ~/.config/shell ]; then
    . ~/.config/shell
fi
EOF

# NPM persistence
# This allows you to persist your npm configuration across container rebuilds.
NPM_DIR=${HOME}/.npm
[ -d $NPM_DIR ] && mv $NPM_DIR ${NPM_DIR}_back
mkdir -p ${local_container_cache}/npm
ln -sfn ${local_container_cache}/npm $NPM_DIR

# GCP persistence
# This allows you to persist your gcloud configuration across container rebuilds.
GCLOUD_CONFIG=${HOME}/.config/google-cloud
mkdir -p $GCLOUD_CONFIG ${local_container_cache}/google-cloud
rm -rf $GCLOUD_CONFIG
ln -sfn ${local_container_cache}/google-cloud $GCLOUD_CONFIG
