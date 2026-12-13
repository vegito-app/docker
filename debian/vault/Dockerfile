FROM debian

ARG TARGETPLATFORM

USER root
ARG debian_version=bookworm

# Vault CLI
RUN apt-get update \
    && apt-get install -y --no-install-recommends vault \
    && rm -rf /var/lib/apt/lists/*

ENV VAULT=vault 
ENV VAULT_ADDR=https://vault.vegito.app 

ARG non_root_user=vault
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

# RUN mkdir -p ${NON_ROOT_HOME}/.cache

# RUN test "$(stat -c '%u:%g' "${NON_ROOT_HOME}/.cache")" \
#     = "${uid}:${gid}" \
#     && test -w "${NON_ROOT_HOME}/.cache"

# COPY container/entrypoint.sh /usr/local/bin/project-container-entrypoint.sh
# COPY container/install.sh /usr/local/bin/project-container-install.sh
# COPY container/install-20_gcloud.sh /usr/local/bin/project-container-install-20_gcloud.sh
# COPY container/install-30_vault.sh /usr/local/bin/project-container-install-30_vault.sh
# COPY container/start.sh /usr/local/bin/project-container-start.sh

COPY --chmod=0755 container/bin/ /usr/local/bin/

# COPY --from=go-build /go/bin/proxy /usr/local/bin/localproxy

# ENTRYPOINT [ "tini", "--", "project-container-entrypoint.sh" ]
# CMD [ "project-container-start.sh" ]

