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

# Preserve the non-root identity inherited from the parent image.
USER ${NON_ROOT_USER}

ENV HOME=${NON_ROOT_HOME}

WORKDIR ${NON_ROOT_HOME}

ARG uid=1000
ARG gid=1000

RUN test "$(id -u)" = "${uid}" \
    && test "$(id -g)" = "${gid}" \
    && test "$(getent passwd "$(id -u)" | cut -d: -f6)" = "${NON_ROOT_HOME}" \
    && test "$HOME" = "${NON_ROOT_HOME}" \
    && test -w "${NON_ROOT_HOME}" \
    && test -x "${NON_ROOT_HOME}"

COPY container/entrypoint.sh /usr/local/bin/vault-container-entrypoint.sh
COPY container/install.sh /usr/local/bin/vault-container-install.sh
COPY container/install-30_vault.sh /usr/local/bin/vault-container-install-30_vault.sh

COPY --chmod=0755 container/bin/ /usr/local/bin/

ENTRYPOINT [ "tini", "--", "vault-container-entrypoint.sh" ]
# CMD [ "vault-container-start.sh" ]

