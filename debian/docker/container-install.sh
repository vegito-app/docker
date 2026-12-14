#!/bin/bash
set -euo pipefail


container_docker_install_success=false
# 🧹 Function called at the end of the script to check for success
check_success() {
    if [ $container_docker_install_success = true ]; then
        echo "♻️ Docker Debian container installed successfully."
    else
        echo "❌ Docker Debian container installation failed."
    fi
}

# 🚨 Register cleanup function to run on script exit
trap check_success EXIT
# Local Container Cache
container_cache=${CONTAINER_CACHE:-${LOCAL_DIR:-${PWD}}/.containers/docker}
mkdir -p $container_cache

mkdir -p ${HOME}/.bashrc.d

cat <<EOF > ~/.bashrc.d/20-docker.sh
export DOCKER_CONFIG=${container_cache}/.docker
export DOCKER_BUILDKIT=1

export BUILDKIT_PROGRESS=plain
export COMPOSE_DOCKER_CLI_BUILD=1

alias dps='docker ps'
alias dpa='docker ps -a'

alias di='docker images'

alias dlog='docker logs -f'
alias dex='docker exec -it'
alias dcu='docker compose up'
alias dcud='docker compose up -d'
alias dcd='docker compose down'
alias dcb='docker compose build'
alias dbx='docker buildx'
alias dbxb='docker buildx bake'
alias dprune='docker system prune -af'
alias dvol='docker volume ls'
alias dnet='docker network ls'

# Docker inspection and security diagnostics

alias dci='docker-containers-inspect'
alias dcs='docker-containers-security'
alias dcp='docker-containers-privileged'
alias dcm='docker-containers-mounts'
alias dcr='docker-containers-resources'
alias dcso='docker-containers-sockets'

# Docker daemon and runtime diagnostics

alias dds='docker-daemon-status'
alias dss='docker-self-status'

# Custom aliases
# Add additional Docker aliases below.
EOF

container_docker_install_success=true