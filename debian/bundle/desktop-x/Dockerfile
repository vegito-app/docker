FROM debian
ARG debian_version=bookworm
ARG TARGETPLATFORM

USER root

# ⚙️ Install minimum dependencies
RUN --mount=type=cache,id=vegito-debian-${debian_version}-${TARGETPLATFORM}-apt-cache,target=/var/cache/apt,sharing=locked \
    --mount=type=cache,id=vegito-debian-${debian_version}-${TARGETPLATFORM}-apt-lib,target=/var/lib/apt,sharing=locked \
    if [ "${debian_version}" = "trixie" ]; then \
    JAVA_PACKAGE=default-jre; \
    EGL_PACKAGE=libegl-mesa0; \
    else \
    JAVA_PACKAGE=openjdk-17-jre; \
    EGL_PACKAGE=libegl1-mesa; \
    fi; \
    apt-get -o Acquire::Retries=3 update && apt-get install -y \
    dbus-x11 \
    libegl1 \
    ${EGL_PACKAGE} \
    libgbm1 \
    libgtk-3-dev libvulkan1 fonts-liberation \
    libnvidia-egl-wayland1 \
    menu-xdg \
    openbox \
    pipx \
    ${JAVA_PACKAGE} \
    wayland-protocols \
    wayland-utils \
    weston \
    x11vnc \
    xdg-utils \
    xinit \
    xorg \
    xvfb \
    xwayland \
    xdotool \
    wmctrl \
    xclip \
    wl-clipboard

# File manager for Openbox desktop
RUN --mount=type=cache,id=vegito-debian-${debian_version}-${TARGETPLATFORM}-apt-cache,target=/var/cache/apt,sharing=locked \
    --mount=type=cache,id=vegito-debian-${debian_version}-${TARGETPLATFORM}-apt-lib,target=/var/lib/apt,sharing=locked \
    apt-get -o Acquire::Retries=3 update && apt-get install -y --no-install-recommends \
    thunar \
    thunar-archive-plugin \
    gvfs \
    gvfs-backends \
    xdg-user-dirs \
    adwaita-icon-theme

RUN --mount=type=cache,id=vegito-debian-${debian_version}-${TARGETPLATFORM}-apt-cache,target=/var/cache/apt,sharing=locked \
    --mount=type=cache,id=vegito-debian-${debian_version}-${TARGETPLATFORM}-apt-lib,target=/var/lib/apt,sharing=locked \
    curl -o /usr/share/keyrings/xpra.asc \
    -L https://xpra.org/xpra.asc && \
    curl -o /etc/apt/sources.list.d/xpra.sources \
    -L https://raw.githubusercontent.com/Xpra-org/xpra/master/packaging/repos/${debian_version}/xpra.sources && \
    apt-get -o Acquire::Retries=3 update && apt-get install -y \
    xpra \
    xpra-codecs-nvidia

# NVIDIA
RUN  --mount=type=cache,id=vegito-debian-${debian_version}-${TARGETPLATFORM}-apt-cache,target=/var/cache/apt,sharing=locked \
    --mount=type=cache,id=vegito-debian-${debian_version}-${TARGETPLATFORM}-apt-lib,target=/var/lib/apt,sharing=locked \
    # sed -i 's/Components: main/Components: main contrib non-free non-free-firmware/' /etc/apt/sources.list.d/debian.sources && \
    apt-get -o Acquire::Retries=3 update && apt-get install -y \
    nvtop \
    mesa-utils \
    mesa-utils-extra \
    libgl1-mesa-dri \
    libglx-mesa0 \
    libglvnd0 \
    libglx0 \
    libegl1 \
    vulkan-tools

# Do not install the following packages, as they are not compatible with the current version of the NVIDIA driver
# Those packages are injected into the container by the nvidia-container-runtime
# xserver-xorg-video-nvidia \
# nvidia-driver \
# nvidia-driver-libs
# nvidia-smi
# nvidia-kernel-dkms

ARG enable_audio=1
ENV ENABLE_AUDIO=${enable_audio}

RUN  --mount=type=cache,id=vegito-debian-${debian_version}-${TARGETPLATFORM}-apt-cache,target=/var/cache/apt,sharing=locked \
    --mount=type=cache,id=vegito-debian-${debian_version}-${TARGETPLATFORM}-apt-lib,target=/var/lib/apt,sharing=locked \
    if [ "$ENABLE_AUDIO" = "1" ]; then \
    apt-get -o Acquire::Retries=3 update && apt-get install -y \
    pulseaudio pulseaudio-utils \
    gstreamer1.0-tools \
    gstreamer1.0-plugins-base \
    gstreamer1.0-plugins-good \
    gstreamer1.0-plugins-bad \
    gstreamer1.0-plugins-ugly \
    python3-gi \
    python3-gst-1.0 \
    gir1.2-gstreamer-1.0 \
    gir1.2-gst-plugins-base-1.0 ; \
    fi

RUN  --mount=type=cache,id=vegito-debian-${debian_version}-${TARGETPLATFORM}-apt-cache,target=/var/cache/apt,sharing=locked \
    --mount=type=cache,id=vegito-debian-${debian_version}-${TARGETPLATFORM}-apt-lib,target=/var/lib/apt,sharing=locked \
    apt-get -o Acquire::Retries=3 update && apt-get install -y \
    ffmpeg \
    gstreamer1.0-libav \
    gstreamer1.0-plugins-good \
    gstreamer1.0-plugins-bad \
    gstreamer1.0-plugins-ugly \
    libx264-dev \
    x264

RUN  --mount=type=cache,id=vegito-debian-${debian_version}-${TARGETPLATFORM}-apt-cache,target=/var/cache/apt,sharing=locked \
    --mount=type=cache,id=vegito-debian-${debian_version}-${TARGETPLATFORM}-apt-lib,target=/var/lib/apt,sharing=locked \
    if [ "$ENABLE_AUDIO" = "1" ]; then \
    apt-get -o Acquire::Retries=3 update && apt-get install -y \
    alsa-utils \
    libasound2 \
    libnotify-bin \
    libpulse0 \
    pavucontrol; \
    fi

ARG non_root_user=desktopx
ARG uid=1000
ARG gid=1000

# NodeJS for Appium
RUN curl -fsSL https://deb.nodesource.com/setup_20.x | bash - && \
    apt-get install -y nodejs 

# Google Chrome ou Chromium selon arch
RUN --mount=type=cache,id=vegito-debian-${debian_version}-${TARGETPLATFORM}-apt-cache,target=/var/cache/apt,sharing=locked \
    --mount=type=cache,id=vegito-debian-${debian_version}-${TARGETPLATFORM}-apt-lib,target=/var/lib/apt,sharing=locked \
    ARCH="$(dpkg --print-architecture)" && \
    if [ "$ARCH" = "amd64" ]; then \
    curl -OL https://dl.google.com/linux/direct/google-chrome-stable_current_amd64.deb && \
    dpkg -i google-chrome-stable_current_amd64.deb && \
    apt-get install -f -y && rm google-chrome-stable_current_amd64.deb ; \
    else \
    apt-get -o Acquire::Retries=3 update && apt-get install -y chromium ; \
    fi

ENV CHROME_LOG_FILE=/tmp/chrome_debug.log

# 👤 Rename non root user
RUN usermod -l ${non_root_user} ${NON_ROOT_USER} \
    && groupmod -n ${non_root_user} ${NON_ROOT_USER} \
    && \
    echo "${non_root_user}:${non_root_user}" | chpasswd && \
    adduser ${non_root_user} sudo && \
    echo "${non_root_user} ALL=(ALL) NOPASSWD:ALL" > /etc/sudoers.d/${non_root_user} && \
    chmod 0440 /etc/sudoers.d/${non_root_user}

ENV NON_ROOT_USER=${non_root_user}

# 📦 Prepare user runtime (useful for xpra / weston / pulseaudio sockets)
ENV XDG_RUNTIME_DIR="/run/user/${uid}"

RUN mkdir -p ${XDG_RUNTIME_DIR} && \
    chmod 700 ${XDG_RUNTIME_DIR} && \
    chown ${uid}:${gid} ${XDG_RUNTIME_DIR}

# Make /bin/sh point to bash (and not dash)
RUN ln -sfn /usr/bin/bash /bin/sh

# Clipboard commands (also available in non-interactive shells).
COPY --chmod=755 bin/ /usr/local/bin/

# 👤 Switch to non-root user
USER ${non_root_user}

WORKDIR ${NON_ROOT_HOME}

# Install nvidia tools for monitoring GPU usage
RUN --mount=type=cache,id=vegito-debian-${debian_version}-${TARGETPLATFORM}-python-build,target=/home/debian/.cache,sharing=locked,uid=${uid},gid=${gid} \
    pipx ensurepath \
    && pipx install nvitop

COPY --chown=${non_root_user}:${non_root_user} xdisplay/xvfb-display-start.sh     /usr/local/bin/desktop-x-display-xvfb.sh     
COPY --chown=${non_root_user}:${non_root_user} xdisplay/xorg-display-start.sh     /usr/local/bin/desktop-x-display-xorg.sh     
COPY --chown=${non_root_user}:${non_root_user} xdisplay/xwayland-display-start.sh /usr/local/bin/desktop-x-display-wayland.sh 
COPY --chown=${non_root_user}:${non_root_user} xdisplay/x11vnc-start.sh           /usr/local/bin/desktop-x-x11vnc-start.sh             
COPY --chown=${non_root_user}:${non_root_user} xdisplay/xpra-start.sh             /usr/local/bin/desktop-x-xpra-start.sh             

COPY --chown=${non_root_user}:${non_root_user} container-enable-nvidia-gl.sh /usr/local/bin/desktop-x-enable-nvidia-gl.sh
COPY --chown=${non_root_user}:${non_root_user} container-nvidia-gl-env.sh    /usr/local/bin/desktop-x-nvidia-gl-env.sh  

COPY --chown=${non_root_user}:${non_root_user} container-display-start.sh   /usr/local/bin/desktop-x-display-start.sh
COPY --chown=${non_root_user}:${non_root_user} container-display-wait.sh    /usr/local/bin/desktop-x-display-wait.sh             
COPY --chown=${non_root_user}:${non_root_user} container-entrypoint.sh      /usr/local/bin/desktop-x-entrypoint.sh
COPY --chown=${non_root_user}:${non_root_user} container-install.sh         /usr/local/bin/desktop-x-install.sh
COPY --chown=${non_root_user}:${non_root_user} container-start.sh           /usr/local/bin/desktop-x-start.sh

RUN chmod +x \
    /usr/local/bin/desktop-x-entrypoint.sh \
    /usr/local/bin/desktop-x-start.sh \
    /usr/local/bin/desktop-x-enable-nvidia-gl.sh \
    /usr/local/bin/desktop-x-nvidia-gl-env.sh  \
    /usr/local/bin/desktop-x-display-xorg.sh \
    /usr/local/bin/desktop-x-xpra-start.sh \
    /usr/local/bin/desktop-x-display-xvfb.sh \
    /usr/local/bin/desktop-x-display-wayland.sh

# 📱 By default, we can pass an APK already mounted in /apk/app.apk
ARG default_apk_path=/apk/app.apk
ENV VEGITO_DOCKER_DEBIAN_DESKTOP_X_DEBUG_APK_PATH=${default_apk_path}

# Enable AVD on start by default
ENV VEGITO_CONTAINER_DISPLAY_START=true

ENV VEGITO_DOCKER_DEBIAN_DESKTOP_X_DISPLAY_MODE=auto
ENV NVIDIA_DRIVER_CAPABILITIES=all
ENV NVIDIA_VISIBLE_DEVICES=all

ENTRYPOINT ["tini", "--", "desktop-x-entrypoint.sh"]
CMD ["desktop-x-start.sh"]
HEALTHCHECK CMD test -f /tmp/.xdisplay-ready || exit 1
ENV NON_ROOT_USER=${non_root_user}