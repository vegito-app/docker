FROM debian
ARG debian_version=bookworm
ARG TARGETPLATFORM

USER root
RUN --mount=type=cache,id=vegito-debian-${debian_version}-${TARGETPLATFORM}-apt-cache,target=/var/cache/apt,sharing=locked \
    --mount=type=cache,id=vegito-debian-${debian_version}-${TARGETPLATFORM}-apt-lib,target=/var/lib/apt,sharing=locked \
    apt-get -o Acquire::Retries=3 update && apt-get install -y \
    cargo \
    cmake \
    curl \
    libc++-dev \
    libc++abi-dev \
    libsdl3-dev \
    libsdl3-ttf-dev \
    libvulkan-dev \
    ninja-build \
    rustc \
    vulkan-tools

ARG non_root_user=rust
ARG uid=1000
ARG gid=1000

# 👤 Rename non root user
RUN usermod -l ${non_root_user} ${NON_ROOT_USER} \
    && groupmod -n ${non_root_user} ${NON_ROOT_USER} \
    && \
    echo "${non_root_user}:${non_root_user}" | chpasswd && \
    adduser ${non_root_user} sudo && \
    echo "${non_root_user} ALL=(ALL) NOPASSWD:ALL" > /etc/sudoers.d/${non_root_user} && \
    chmod 0440 /etc/sudoers.d/${non_root_user}

USER ${non_root_user}    

ENV NON_ROOT_USER=${non_root_user}

WORKDIR ${NON_ROOT_HOME}
