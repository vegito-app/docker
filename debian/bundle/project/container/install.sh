#!/bin/bash

set -euo pipefail
trap 'echo "Exited with code $?."' EXIT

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


cat <<EOF >> ~/.zshrc
if [ -f ~/.config/shell ]; then
    . ~/.config/shell
fi
EOF

project-container-install-20_gcloud.sh

# NPM persistence
# This allows you to persist your npm configuration across container rebuilds.
NPM_DIR=${HOME}/.npm
[ -d $NPM_DIR ] && mv $NPM_DIR ${NPM_DIR}_back
mkdir -p ${local_container_cache}/npm
ln -sfn ${local_container_cache}/npm $NPM_DIR

# GCloud configuration persistence.

GCLOUD_CONFIG="${HOME}/.config/gcloud"
GCLOUD_PERSISTENT_DIR="${local_container_cache}/gcloud"

mkdir -p "$(dirname "$GCLOUD_CONFIG")"
mkdir -p "$GCLOUD_PERSISTENT_DIR"

chmod 700 "$GCLOUD_PERSISTENT_DIR"

# Protect existing ADC.
if [[ -f "$GCLOUD_PERSISTENT_DIR/application_default_credentials.json" ]]; then
    chmod 600 "$GCLOUD_PERSISTENT_DIR/application_default_credentials.json"
fi

# Refuse to overwrite an existing configuration directory.
if [[ ! -L "$GCLOUD_CONFIG" && -e "$GCLOUD_CONFIG" ]]; then
    echo "Existing GCloud configuration requires migration." >&2
    exit 1
fi

ln -sfnT "$GCLOUD_PERSISTENT_DIR" "$GCLOUD_CONFIG"

cat <<EOF > "${HOME}/.bashrc.d/21-gcloud-adc.sh"
export GOOGLE_APPLICATION_CREDENTIALS="\${GOOGLE_APPLICATION_CREDENTIALS:-${GCLOUD_PERSISTENT_DIR}/application_default_credentials.json}"
EOF

project-container-install-30_vault.sh
