FROM debian-golang AS go-build
ARG debian_version=bookworm
ARG TARGETPLATFORM

ARG uid=1000
ARG gid=1000
ARG go_pkg=/go/pkg
ARG go_cache=/root/.cache/go-build
ENV GOMODCACHE=${go_pkg}/mod
ENV GOCACHE=${go_cache}
ENV GOBIN=/go/bin
ENV CGO_ENABLED=0
RUN --mount=type=cache,id=vegito-debian-${TARGETPLATFORM}-${debian_version}-root-go-pkg,target=${go_pkg},sharing=locked  \
    --mount=type=cache,id=vegito-debian-${TARGETPLATFORM}-${debian_version}-root-go-build,target=${go_cache},sharing=locked  \
    go install -v github.com/vegito-app/local/proxy@e57ffca0fce2a5382ecb3da5293e2470b932fc7f

FROM debian

ARG TARGETPLATFORM

USER root
ARG debian_version=bookworm

RUN --mount=type=cache,id=vegito-debian-${debian_version}-${TARGETPLATFORM}-apt-cache,target=/var/cache/apt,sharing=locked \
    --mount=type=cache,id=vegito-debian-${debian_version}-${TARGETPLATFORM}-apt-lib,target=/var/lib/apt,sharing=locked \
    if [ "${debian_version}" = "trixie" ]; then \
    JAVA_PACKAGE=default-jdk; \
    LIBNCURSES_PACKAGE=libncurses6; \
    else \
    JAVA_PACKAGE=openjdk-17-jdk; \
    LIBNCURSES_PACKAGE=libncurses5; \
    fi; \
    apt-get -o Acquire::Retries=3 update && apt-get install -y \
    libbz2-1.0 \
    libc6 \
    libcairo2-dev \
    libgif-dev \
    libglu1-mesa \
    libjpeg-dev \
    libpango1.0-dev \
    librsvg2-dev \
    libstdc++6 \
    graphviz \
    lsb-release \
    ${JAVA_PACKAGE} \
    ${LIBNCURSES_PACKAGE}

# GCP CLI
RUN --mount=type=cache,id=local-builder-${TARGETPLATFORM}-apt-cache,target=/var/cache/apt,sharing=locked \
    --mount=type=cache,id=local-builder-${TARGETPLATFORM}-apt-lib,target=/var/lib/apt,sharing=locked \
    echo "deb [signed-by=/usr/share/keyrings/cloud.google.gpg] https://packages.cloud.google.com/apt cloud-sdk main" | \
    tee -a /etc/apt/sources.list.d/google-cloud-sdk.list \
    && curl https://packages.cloud.google.com/apt/doc/apt-key.gpg | gpg --dearmor -o /usr/share/keyrings/cloud.google.gpg \
    && apt-get -o Acquire::Retries=3 update && apt-get install -y \
    google-cloud-cli-gke-gcloud-auth-plugin \
    google-cloud-cli

ENV GCLOUD=gcloud

ARG gitleaks_version=8.28.0

RUN case "$TARGETPLATFORM" in "linux/amd64") \
    url="https://github.com/gitleaks/gitleaks/releases/download/v${gitleaks_version}/gitleaks_${gitleaks_version}_linux_x64.tar.gz" ; \
    ;; \
    "linux/arm64") \
    url="https://github.com/gitleaks/gitleaks/releases/download/v${gitleaks_version}/gitleaks_${gitleaks_version}_linux_arm64.tar.gz" ; \
    ;; \
    *) echo >&2 "warning: unsupported 'gitleaks' architecture ($TARGETPLATFORM); skipping"; exit 0 ;; \
    esac; \
    echo "Downloading gitleaks from $url"; \
    curl -L -o /tmp/gitleaks.tar.gz $url \
    && mkdir -p /tmp/gitleaks \
    && tar -xvzf /tmp/gitleaks.tar.gz -C /tmp/gitleaks \
    && mv /tmp/gitleaks/gitleaks /usr/local/bin/gitleaks \
    && rm -rf /tmp/gitleaks \
    && gitleaks version

# HashiCorp APT repository
RUN curl -fsSL https://apt.releases.hashicorp.com/gpg \
    | gpg --dearmor -o /usr/share/keyrings/hashicorp-archive-keyring.gpg \
    && echo "deb [signed-by=/usr/share/keyrings/hashicorp-archive-keyring.gpg] https://apt.releases.hashicorp.com $(. /etc/os-release && echo "$VERSION_CODENAME") main" \
    > /etc/apt/sources.list.d/hashicorp.list

# Vault CLI
RUN apt-get update \
    && apt-get install -y --no-install-recommends vault \
    && rm -rf /var/lib/apt/lists/*

ENV VAULT=vault 
ENV VAULT_ADDR=https://vault.vegito.app 

ARG non_root_user=project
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

RUN ln -sf /usr/bin/bash /usr/bin/sh

USER ${non_root_user}    

ENV NON_ROOT_USER=${non_root_user}

WORKDIR ${NON_ROOT_HOME}

RUN mkdir -p ${NON_ROOT_HOME}/.cache

RUN test "$(stat -c '%u:%g' "${NON_ROOT_HOME}/.cache")" \
    = "${uid}:${gid}" \
    && test -w "${NON_ROOT_HOME}/.cache"

ENV PATH=${PATH}:${NON_ROOT_HOME}/go/bin

ENV NVM_DIR=${NON_ROOT_HOME}/nvm

ARG nvm_version
ARG node_version
RUN --mount=type=cache,id=local-builder-${debian_version}-${TARGETPLATFORM}-npm-cache,target=${NON_ROOT_HOME}/.npm,sharing=locked,uid=${uid},gid=${gid} \
    --mount=type=cache,id=local-builder-${debian_version}-${TARGETPLATFORM}-node-gyp,target=${NON_ROOT_HOME}/.cache/node-gyp,sharing=locked,uid=${uid},gid=${gid} \
    set -e ; \
    # 
    mkdir -p ${NVM_DIR} ; \
    #
    curl -o- https://raw.githubusercontent.com/nvm-sh/nvm/v${nvm_version}/install.sh | bash - ; \
    . ${NVM_DIR}/nvm.sh ; \
    nvm install ${node_version} ; \
    nvm alias default ${node_version} ; \
    nvm use default ;  \
    # 
    npm install -g \
    depcheck \
    firebase-tools \
    npm-check-updates \
    npm-check \
    npm \
    @devcontainers/cli

ENV NODE_PATH=$NVM_DIR/versions/node/v${node_version}/lib/node_modules
ENV PATH=$NVM_DIR/versions/node/v${node_version}/bin:$PATH

ENV PATH=${NON_ROOT_HOME}/bin:$PATH

COPY container/entrypoint.sh /usr/local/bin/project-container-entrypoint.sh
COPY container/install.sh /usr/local/bin/project-container-install.sh
COPY container/install-20_gcloud.sh /usr/local/bin/project-container-install-20_gcloud.sh
COPY container/install-30_vault.sh /usr/local/bin/project-container-install-30_vault.sh
COPY container/install-40_ssh.sh /usr/local/bin/project-container-install-40_ssh.sh
COPY container/start.sh /usr/local/bin/project-container-start.sh

COPY --chmod=0755 container/bin/ /usr/local/bin/
COPY --from=vegito-app --chmod=0755 bin/ /usr/local/bin/

COPY --from=go-build /go/bin/proxy /usr/local/bin/localproxy

ENTRYPOINT [ "tini", "--", "project-container-entrypoint.sh" ]
CMD [ "project-container-start.sh" ]

