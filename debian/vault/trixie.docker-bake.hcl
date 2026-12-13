# Debian Trixie Vault layer. Load alongside the generic vault/docker-bake.hcl.
# Assumes generic target vegito-debian-vault-base and named context debian.

target "vegito-trixie-debian-vault-base" {
  inherits = ["vegito-debian-vault-base"]
  args = {
    debian_version = "trixie"
  }
}

variable "VEGITO_DOCKER_TRIXIE_DEBIAN_VAULT_IMAGE_VERSION" {
  default = "${VEGITO_DOCKER_PUBLIC_IMAGES_BASE_NAME}:trixie-debian-vault-${VERSION}"
}

variable "VEGITO_DOCKER_TRIXIE_DEBIAN_VAULT_IMAGE_LATEST" {
  default = "${VEGITO_DOCKER_PUBLIC_IMAGES_BASE_NAME}:trixie-debian-vault-latest"
}

variable "VEGITO_DOCKER_TRIXIE_DEBIAN_VAULT_IMAGE_REGISTRY_CACHE" {
  default = "${VEGITO_DOCKER_CACHE_IMAGES_BASE}/trixie-debian-vault"
}

variable "VEGITO_DOCKER_TRIXIE_DEBIAN_VAULT_IMAGE_DOCKER_BUILDX_LOCAL_CACHE_VERSION" {
  default = "${VEGITO_DOCKER_BUILDX_LOCAL_CACHE_DIR}/trixie-debian-vault-version"
}

variable "VEGITO_DOCKER_TRIXIE_DEBIAN_VAULT_IMAGE_DOCKER_BUILDX_LOCAL_CACHE_LATEST" {
  default = "${VEGITO_DOCKER_BUILDX_LOCAL_CACHE_DIR}/trixie-debian-vault-latest"
}

variable "VEGITO_DOCKER_TRIXIE_DEBIAN_VAULT_IMAGE_DOCKER_BUILDX_CACHE_WRITE_VERSION" {
  default = "type=local,mode=max,dest=${VEGITO_DOCKER_TRIXIE_DEBIAN_VAULT_IMAGE_DOCKER_BUILDX_LOCAL_CACHE_VERSION}"
}

variable "VEGITO_DOCKER_TRIXIE_DEBIAN_VAULT_IMAGE_DOCKER_BUILDX_LOCAL_CACHE_READ_VERSION" {
  default = "type=local,src=${VEGITO_DOCKER_TRIXIE_DEBIAN_VAULT_IMAGE_DOCKER_BUILDX_LOCAL_CACHE_VERSION}"
}

variable "VEGITO_DOCKER_TRIXIE_DEBIAN_VAULT_IMAGE_DOCKER_BUILDX_CACHE_WRITE_LATEST" {
  default = "type=local,mode=max,dest=${VEGITO_DOCKER_TRIXIE_DEBIAN_VAULT_IMAGE_DOCKER_BUILDX_LOCAL_CACHE_LATEST}"
}

variable "VEGITO_DOCKER_TRIXIE_DEBIAN_VAULT_IMAGE_DOCKER_BUILDX_LOCAL_CACHE_READ_LATEST" {
  default = "type=local,src=${VEGITO_DOCKER_TRIXIE_DEBIAN_VAULT_IMAGE_DOCKER_BUILDX_LOCAL_CACHE_LATEST}"
}

group "vegito-trixie-debian-vault-ci" {
  targets = [
    "vegito-trixie-debian-vault-version-ci",
    "vegito-trixie-debian-vault-latest-ci",
  ]
}

target "vegito-trixie-debian-vault-version-ci" {
  inherits = ["vegito-trixie-debian-vault-base"]
  contexts = {
    debian = "target:vegito-trixie-debian-version-ci"
  }
  tags = [VEGITO_DOCKER_TRIXIE_DEBIAN_VAULT_IMAGE_VERSION]
  cache-from = concat(
    USE_REGISTRY_CACHE ? ["type=registry,ref=${VEGITO_DOCKER_TRIXIE_DEBIAN_VAULT_IMAGE_REGISTRY_CACHE}"] : [],
    ENABLE_LOCAL_CACHE ? [VEGITO_DOCKER_TRIXIE_DEBIAN_VAULT_IMAGE_DOCKER_BUILDX_LOCAL_CACHE_READ_VERSION] : [],
    [VEGITO_DOCKER_TRIXIE_DEBIAN_VAULT_IMAGE_LATEST]
  )
  cache-to = concat(
    ENABLE_LOCAL_CACHE ? [VEGITO_DOCKER_TRIXIE_DEBIAN_VAULT_IMAGE_DOCKER_BUILDX_CACHE_WRITE_VERSION] : []
  )
  platforms = platforms
}

target "vegito-trixie-debian-vault-latest-ci" {
  inherits = ["vegito-trixie-debian-vault-base"]
  contexts = {
    debian = "target:vegito-trixie-debian-latest-ci"
  }
  tags = [VEGITO_DOCKER_TRIXIE_DEBIAN_VAULT_IMAGE_LATEST]
  cache-from = concat(
    USE_REGISTRY_CACHE ? ["type=registry,ref=${VEGITO_DOCKER_TRIXIE_DEBIAN_VAULT_IMAGE_REGISTRY_CACHE}"] : [],
    ENABLE_LOCAL_CACHE ? [VEGITO_DOCKER_TRIXIE_DEBIAN_VAULT_IMAGE_DOCKER_BUILDX_LOCAL_CACHE_READ_LATEST] : [],
    [VEGITO_DOCKER_TRIXIE_DEBIAN_VAULT_IMAGE_LATEST]
  )
  cache-to = concat(
    USE_REGISTRY_CACHE ? ["type=registry,ref=${VEGITO_DOCKER_TRIXIE_DEBIAN_VAULT_IMAGE_REGISTRY_CACHE},mode=max"] : [],
    ENABLE_LOCAL_CACHE ? [VEGITO_DOCKER_TRIXIE_DEBIAN_VAULT_IMAGE_DOCKER_BUILDX_CACHE_WRITE_LATEST] : [],
    ["type=inline"]
  )
  platforms = platforms
}

target "vegito-trixie-debian-vault" {
  inherits = ["vegito-trixie-debian-vault-base"]
  contexts = {
    debian = "target:vegito-trixie-debian"
  }
  tags = [VEGITO_DOCKER_TRIXIE_DEBIAN_VAULT_IMAGE_VERSION, VEGITO_DOCKER_TRIXIE_DEBIAN_VAULT_IMAGE_LATEST]
  cache-from = concat(
    USE_REGISTRY_CACHE ? ["type=registry,ref=${VEGITO_DOCKER_TRIXIE_DEBIAN_VAULT_IMAGE_REGISTRY_CACHE}"] : [],
    ENABLE_LOCAL_CACHE ? [VEGITO_DOCKER_TRIXIE_DEBIAN_VAULT_IMAGE_DOCKER_BUILDX_LOCAL_CACHE_READ_LATEST] : [],
    [VEGITO_DOCKER_TRIXIE_DEBIAN_VAULT_IMAGE_LATEST]
  )
  cache-to = concat(
    ENABLE_LOCAL_CACHE ? [VEGITO_DOCKER_TRIXIE_DEBIAN_VAULT_IMAGE_DOCKER_BUILDX_CACHE_WRITE_LATEST] : []
  )
}

variable "VEGITO_DOCKER_TRIXIE_DEBIAN_VAULT_PROJECT_GOLANG_DOCKER_IMAGE_VERSION" {
  default = "${VEGITO_DOCKER_PUBLIC_IMAGES_BASE_NAME}:trixie-debian-vault-project-golang-docker-${VERSION}"
}

variable "VEGITO_DOCKER_TRIXIE_DEBIAN_VAULT_PROJECT_GOLANG_DOCKER_IMAGE_LATEST" {
  default = "${VEGITO_DOCKER_PUBLIC_IMAGES_BASE_NAME}:trixie-debian-vault-project-golang-docker-latest"
}

variable "VEGITO_DOCKER_TRIXIE_DEBIAN_VAULT_PROJECT_GOLANG_DOCKER_IMAGE_REGISTRY_CACHE" {
  default = "${VEGITO_DOCKER_CACHE_IMAGES_BASE}/trixie-debian-vault-project-golang-docker"
}

variable "VEGITO_DOCKER_TRIXIE_DEBIAN_VAULT_PROJECT_GOLANG_DOCKER_IMAGE_DOCKER_BUILDX_LOCAL_CACHE_VERSION" {
  default = "${VEGITO_DOCKER_BUILDX_LOCAL_CACHE_DIR}/trixie-debian-vault-project-golang-docker-version"
}

variable "VEGITO_DOCKER_TRIXIE_DEBIAN_VAULT_PROJECT_GOLANG_DOCKER_IMAGE_DOCKER_BUILDX_LOCAL_CACHE_LATEST" {
  default = "${VEGITO_DOCKER_BUILDX_LOCAL_CACHE_DIR}/trixie-debian-vault-project-golang-docker-latest"
}

variable "VEGITO_DOCKER_TRIXIE_DEBIAN_VAULT_PROJECT_GOLANG_DOCKER_IMAGE_DOCKER_BUILDX_CACHE_WRITE_VERSION" {
  default = "type=local,mode=max,dest=${VEGITO_DOCKER_TRIXIE_DEBIAN_VAULT_PROJECT_GOLANG_DOCKER_IMAGE_DOCKER_BUILDX_LOCAL_CACHE_VERSION}"
}

variable "VEGITO_DOCKER_TRIXIE_DEBIAN_VAULT_PROJECT_GOLANG_DOCKER_IMAGE_DOCKER_BUILDX_LOCAL_CACHE_READ_VERSION" {
  default = "type=local,src=${VEGITO_DOCKER_TRIXIE_DEBIAN_VAULT_PROJECT_GOLANG_DOCKER_IMAGE_DOCKER_BUILDX_LOCAL_CACHE_VERSION}"
}

variable "VEGITO_DOCKER_TRIXIE_DEBIAN_VAULT_PROJECT_GOLANG_DOCKER_IMAGE_DOCKER_BUILDX_CACHE_WRITE_LATEST" {
  default = "type=local,mode=max,dest=${VEGITO_DOCKER_TRIXIE_DEBIAN_VAULT_PROJECT_GOLANG_DOCKER_IMAGE_DOCKER_BUILDX_LOCAL_CACHE_LATEST}"
}

variable "VEGITO_DOCKER_TRIXIE_DEBIAN_VAULT_PROJECT_GOLANG_DOCKER_IMAGE_DOCKER_BUILDX_LOCAL_CACHE_READ_LATEST" {
  default = "type=local,src=${VEGITO_DOCKER_TRIXIE_DEBIAN_VAULT_PROJECT_GOLANG_DOCKER_IMAGE_DOCKER_BUILDX_LOCAL_CACHE_LATEST}"
}

group "vegito-trixie-debian-vault-project-golang-docker-ci" {
  targets = [
    "vegito-trixie-debian-vault-project-golang-docker-version-ci",
    "vegito-trixie-debian-vault-project-golang-docker-latest-ci",
  ]
}

target "vegito-trixie-debian-vault-project-golang-docker-version-ci" {
  inherits = ["vegito-trixie-debian-vault-base"]
  contexts = {
    debian = "target:vegito-trixie-debian-project-golang-docker-version-ci"
  }
  tags = [VEGITO_DOCKER_TRIXIE_DEBIAN_VAULT_PROJECT_GOLANG_DOCKER_IMAGE_VERSION]
  cache-from = concat(
    USE_REGISTRY_CACHE ? ["type=registry,ref=${VEGITO_DOCKER_TRIXIE_DEBIAN_VAULT_PROJECT_GOLANG_DOCKER_IMAGE_REGISTRY_CACHE}"] : [],
    ENABLE_LOCAL_CACHE ? [VEGITO_DOCKER_TRIXIE_DEBIAN_VAULT_PROJECT_GOLANG_DOCKER_IMAGE_DOCKER_BUILDX_LOCAL_CACHE_READ_VERSION] : [],
    [VEGITO_DOCKER_TRIXIE_DEBIAN_VAULT_PROJECT_GOLANG_DOCKER_IMAGE_LATEST]
  )
  cache-to = concat(
    ENABLE_LOCAL_CACHE ? [VEGITO_DOCKER_TRIXIE_DEBIAN_VAULT_PROJECT_GOLANG_DOCKER_IMAGE_DOCKER_BUILDX_CACHE_WRITE_VERSION] : []
  )
  platforms = platforms
}

target "vegito-trixie-debian-vault-project-golang-docker-latest-ci" {
  inherits = ["vegito-trixie-debian-vault-base"]
  contexts = {
    debian = "target:vegito-trixie-debian-project-golang-docker-latest-ci"
  }
  tags = [VEGITO_DOCKER_TRIXIE_DEBIAN_VAULT_PROJECT_GOLANG_DOCKER_IMAGE_LATEST]
  cache-from = concat(
    USE_REGISTRY_CACHE ? ["type=registry,ref=${VEGITO_DOCKER_TRIXIE_DEBIAN_VAULT_PROJECT_GOLANG_DOCKER_IMAGE_REGISTRY_CACHE}"] : [],
    ENABLE_LOCAL_CACHE ? [VEGITO_DOCKER_TRIXIE_DEBIAN_VAULT_PROJECT_GOLANG_DOCKER_IMAGE_DOCKER_BUILDX_LOCAL_CACHE_READ_LATEST] : [],
    [VEGITO_DOCKER_TRIXIE_DEBIAN_VAULT_PROJECT_GOLANG_DOCKER_IMAGE_LATEST]
  )
  cache-to = concat(
    USE_REGISTRY_CACHE ? ["type=registry,ref=${VEGITO_DOCKER_TRIXIE_DEBIAN_VAULT_PROJECT_GOLANG_DOCKER_IMAGE_REGISTRY_CACHE},mode=max"] : [],
    ENABLE_LOCAL_CACHE ? [VEGITO_DOCKER_TRIXIE_DEBIAN_VAULT_PROJECT_GOLANG_DOCKER_IMAGE_DOCKER_BUILDX_CACHE_WRITE_LATEST] : [],
    ["type=inline"]
  )
  platforms = platforms
}

target "vegito-trixie-debian-vault-project-golang-docker" {
  inherits = ["vegito-trixie-debian-vault-base"]
  contexts = {
    debian = "target:vegito-trixie-debian-project-golang-docker"
  }
  tags = [VEGITO_DOCKER_TRIXIE_DEBIAN_VAULT_PROJECT_GOLANG_DOCKER_IMAGE_VERSION, VEGITO_DOCKER_TRIXIE_DEBIAN_VAULT_PROJECT_GOLANG_DOCKER_IMAGE_LATEST]
  cache-from = concat(
    USE_REGISTRY_CACHE ? ["type=registry,ref=${VEGITO_DOCKER_TRIXIE_DEBIAN_VAULT_PROJECT_GOLANG_DOCKER_IMAGE_REGISTRY_CACHE}"] : [],
    ENABLE_LOCAL_CACHE ? [VEGITO_DOCKER_TRIXIE_DEBIAN_VAULT_PROJECT_GOLANG_DOCKER_IMAGE_DOCKER_BUILDX_LOCAL_CACHE_READ_LATEST] : [],
    [VEGITO_DOCKER_TRIXIE_DEBIAN_VAULT_PROJECT_GOLANG_DOCKER_IMAGE_LATEST]
  )
  cache-to = concat(
    ENABLE_LOCAL_CACHE ? [VEGITO_DOCKER_TRIXIE_DEBIAN_VAULT_PROJECT_GOLANG_DOCKER_IMAGE_DOCKER_BUILDX_CACHE_WRITE_LATEST] : []
  )
}

group "vegito-trixie-debian-vault-local" {
  targets = [
    "vegito-trixie-debian-vault",
    "vegito-trixie-debian-vault-project-golang-docker",
  ]
}

group "vegito-trixie-debian-vault-all-ci" {
  targets = [
    "vegito-trixie-debian-vault-ci",
    "vegito-trixie-debian-vault-project-golang-docker-ci",
  ]
}
