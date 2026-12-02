#!/usr/bin/env bash

set -euo pipefail

KEYRING="/usr/share/keyrings/nvidia-container-toolkit-keyring.gpg"
APT_SOURCE="/etc/apt/sources.list.d/nvidia-container-toolkit.list"
NVIDIA_REPOSITORY="https://nvidia.github.io/libnvidia-container"

RESTART_DOCKER="${RESTART_DOCKER:-false}"

log() {
    printf '\n=== %s ===\n' "$*"
}

fail() {
    printf '❌ %s\n' "$*" >&2
    exit 1
}

# --- [1] Validate host ---

log "[1/7] Checking host"

source /etc/os-release

[[ "${ID}" == "debian" ]] ||
    fail "Expected Debian, got ${PRETTY_NAME}"

command -v docker >/dev/null ||
    fail "Docker is not installed"

command -v nvidia-smi >/dev/null ||
    fail "NVIDIA driver is not installed"

nvidia-smi ||
    fail "NVIDIA driver is not operational"

# --- [2] Backup configuration ---

log "[2/7] Backing up configuration"

BACKUP="/var/backups/nvidia-container-toolkit/$(date +%Y%m%d-%H%M%S)"

sudo mkdir -p "$BACKUP"

for path in \
    /etc/docker/daemon.json \
    /etc/nvidia-container-runtime \
    /etc/cdi \
    "$APT_SOURCE"
do
    if [[ -e "$path" ]]; then
        sudo cp -a "$path" "$BACKUP/"
    fi
done

# --- [3] Configure repository ---

log "[3/7] Configuring NVIDIA APT repository"

sudo apt-get update
sudo apt-get install -y ca-certificates curl gnupg

curl -fsSL "${NVIDIA_REPOSITORY}/gpgkey" |
    sudo gpg \
        --batch \
        --yes \
        --dearmor \
        -o "$KEYRING"

curl -fsSL \
    "${NVIDIA_REPOSITORY}/stable/deb/nvidia-container-toolkit.list" |
    sed "s#deb https://#deb [signed-by=${KEYRING}] https://#g" |
    sudo tee "$APT_SOURCE" >/dev/null

sudo apt-get update

# --- [4] Install toolkit ---

log "[4/7] Installing NVIDIA Container Toolkit"

apt-cache policy nvidia-container-toolkit

sudo apt-get install -y \
    nvidia-container-toolkit \
    nvidia-container-toolkit-base \
    libnvidia-container1 \
    libnvidia-container-tools

# --- [5] Configure Docker runtime ---

log "[5/7] Configuring Docker runtime"

sudo /usr/bin/nvidia-ctk runtime configure \
    --runtime=docker

# --- [6] Configure CDI ---

log "[6/7] Configuring CDI"

if systemctl cat nvidia-cdi-refresh.path >/dev/null 2>&1; then

    echo "Automatic CDI refresh available"

    # Avoid duplicate CDI device definitions
    if [[ -f /etc/cdi/nvidia.yaml ]]; then
        sudo mv /etc/cdi/nvidia.yaml \
            "$BACKUP/nvidia-cdi-manual.yaml"
    fi

    sudo systemctl enable --now nvidia-cdi-refresh.path
    sudo systemctl restart nvidia-cdi-refresh.service

else

    echo "Using manual CDI generation"

    sudo mkdir -p /etc/cdi

    sudo /usr/bin/nvidia-ctk cdi generate \
        --output=/etc/cdi/nvidia.yaml

fi

# --- [7] Validate installation ---

log "[7/7] Validating installation"

/usr/bin/nvidia-ctk --version

/usr/bin/nvidia-container-runtime --version

if ! sudo /usr/bin/nvidia-ctk cdi list; then
    echo "⚠️ CDI list command unavailable or failed"
fi

if [[ "$RESTART_DOCKER" == "true" ]]; then

    sudo systemctl restart docker

else

    echo "⚠️ Docker restart skipped"
    echo "Run 'sudo systemctl restart docker' during maintenance if needed"

fi

log "DONE"

echo "Backup: $BACKUP"