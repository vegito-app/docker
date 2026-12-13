variable "VEGITO_DOCKER_DEBIAN_VAULT_DIR" {
  default = "${VEGITO_DOCKER_DEBIAN_DIR}/vault"
}

variable "VEGITO_DOCKER_DEBIAN_PROJECT_IMAGE_VERSION" {
  default = "${VEGITO_DOCKER_PUBLIC_IMAGES_BASE_NAME}:debian-vault-${VERSION}"
}

variable "VEGITO_DOCKER_DEBIAN_VAULT_PROJECT_IMAGE_VERSION" {
  default = "${VEGITO_DOCKER_PUBLIC_IMAGES_BASE_NAME}:debian-vault-project-${VERSION}"
}

variable "VEGITO_DOCKER_DEBIAN_PROJECT_IMAGE_LATEST" {
  default = "${VEGITO_DOCKER_PUBLIC_IMAGES_BASE_NAME}:debian-vault-latest"
}

variable "VEGITO_DOCKER_DEBIAN_VAULT_PROJECT_IMAGE_LATEST" {
  default = "${VEGITO_DOCKER_PUBLIC_IMAGES_BASE_NAME}:debian-vault-project-latest"
}

variable "VEGITO_DOCKER_DEBIAN_PROJECT_IMAGE_REGISTRY_CACHE" {
  default = "${VEGITO_DOCKER_CACHE_IMAGES_BASE}/debian-vault"
}

variable "VEGITO_DOCKER_DEBIAN_PROJECT_IMAGE_DOCKER_BUILDX_LOCAL_CACHE_VERSION" {
  default = "${VEGITO_DOCKER_BUILDX_LOCAL_CACHE_DIR}/debian-vault-version"
}

variable "VEGITO_DOCKER_DEBIAN_PROJECT_IMAGE_DOCKER_BUILDX_LOCAL_CACHE_LATEST" {
  default = "${VEGITO_DOCKER_BUILDX_LOCAL_CACHE_DIR}/debian-vault-latest"
}

variable "VEGITO_DOCKER_DEBIAN_PROJECT_IMAGE_DOCKER_BUILDX_CACHE_WRITE_VERSION" {
  description = "local write cache (version)"
  default     = "type=local,mode=max,dest=${VEGITO_DOCKER_DEBIAN_PROJECT_IMAGE_DOCKER_BUILDX_LOCAL_CACHE_VERSION}"
}

variable "VEGITO_DOCKER_DEBIAN_PROJECT_IMAGE_DOCKER_BUILDX_CACHE_WRITE_LATEST" {
  description = "local write cache (latest)"
  default     = "type=local,mode=max,dest=${VEGITO_DOCKER_DEBIAN_PROJECT_IMAGE_DOCKER_BUILDX_LOCAL_CACHE_LATEST}"
}

variable "VEGITO_DOCKER_DEBIAN_PROJECT_IMAGE_DOCKER_BUILDX_LOCAL_CACHE_READ_VERSION" {
  description = "local read cache (version)"
  default     = "type=local,src=${VEGITO_DOCKER_DEBIAN_PROJECT_IMAGE_DOCKER_BUILDX_LOCAL_CACHE_VERSION}"
}

variable "VEGITO_DOCKER_DEBIAN_PROJECT_IMAGE_DOCKER_BUILDX_LOCAL_CACHE_READ_LATEST" {
  description = "local read cache (latest)"
  default     = "type=local,src=${VEGITO_DOCKER_DEBIAN_PROJECT_IMAGE_DOCKER_BUILDX_LOCAL_CACHE_LATEST}"
}

group "vegito-debian-project-golang-docker" {
  targets = [
    "vegito-debian-vault",
    "vegito-debian-vault-project-golang-docker",
  ]
}

group "vegito-debian-project-golang-docker-ci" {
  targets = [
    "vegito-debian-vault-ci",
    "vegito-debian-vault-project-golang-docker-ci",
  ]
}

group "vegito-debian-vault-ci" {
  targets = [
    "vegito-debian-vault-version-ci",
    "vegito-debian-vault-latest-ci",
  ]
}

group "vegito-debian-vault-project-golang-docker-ci" {
  targets = [
    "vegito-debian-vault-project-golang-docker-version-ci",
    "vegito-debian-vault-project-golang-docker-latest-ci",
  ]
}

group "vegito-debian-vault-vscode-golang-ci" {
  targets = [
    "vegito-debian-vault-vscode-golang-version-ci",
    "vegito-debian-vault-vscode-golang-latest-ci",
  ]
}

target "vegito-debian-vault-base" {

  context    = VEGITO_DOCKER_DEBIAN_VAULT_DIR
  dockerfile = "Dockerfile"
}

target "vegito-debian-vault-project-golang-docker-version-ci" {
  contexts = {
    debian        = "target:vegito-debian-project-golang-docker-version-ci"
  }
  inherits = ["vegito-debian-vault-version-ci"]
  tags = [
    VEGITO_DOCKER_DEBIAN_VAULT_PROJECT_IMAGE_VERSION,
  ]
}

target "vegito-debian-vault-version-ci" {
  inherits = ["vegito-debian-vault-base"]
  contexts = {
    debian        = "target:vegito-debian"
  }
  tags = [
    VEGITO_DOCKER_DEBIAN_PROJECT_IMAGE_VERSION,
  ]
  cache-from = concat(
    USE_REGISTRY_CACHE ? [
      "type=registry,ref=${VEGITO_DOCKER_DEBIAN_PROJECT_IMAGE_REGISTRY_CACHE}"
    ] : [],
    ENABLE_LOCAL_CACHE ? [
      VEGITO_DOCKER_DEBIAN_PROJECT_IMAGE_DOCKER_BUILDX_LOCAL_CACHE_READ_VERSION
    ] : [],
    [
      VEGITO_DOCKER_DEBIAN_PROJECT_IMAGE_LATEST
    ]
  )
  cache-to = concat(
    ENABLE_LOCAL_CACHE ? [
      VEGITO_DOCKER_DEBIAN_PROJECT_IMAGE_DOCKER_BUILDX_CACHE_WRITE_VERSION,
    ] : []
  )
  platforms = platforms
}

target "vegito-debian-vault-project-golang-docker-latest-ci" {
  inherits = ["vegito-debian-vault-latest-ci"]
  contexts = {
    debian        = "target:vegito-debian-project-golang-docker-latest-ci"
  }
  tags = [
    VEGITO_DOCKER_DEBIAN_VAULT_PROJECT_IMAGE_LATEST,
  ]
}

target "vegito-debian-vault-latest-ci" {
  inherits = ["vegito-debian-vault-base"]
  contexts = {
    debian        = "target:vegito-debian-latest-ci"
  }
  tags = [
    VEGITO_DOCKER_DEBIAN_PROJECT_IMAGE_LATEST,
  ]
  cache-from = concat(
    USE_REGISTRY_CACHE ? [
      "type=registry,ref=${VEGITO_DOCKER_DEBIAN_PROJECT_IMAGE_REGISTRY_CACHE}",
      "type=registry,ref=${VEGITO_DOCKER_DEBIAN_IMAGE_REGISTRY_CACHE}"
    ] : [],
    ENABLE_LOCAL_CACHE ? [
      VEGITO_DOCKER_DEBIAN_PROJECT_IMAGE_DOCKER_BUILDX_LOCAL_CACHE_READ_LATEST
    ] : [],
    [
      VEGITO_DOCKER_DEBIAN_PROJECT_IMAGE_LATEST,
      VEGITO_DOCKER_DEBIAN_IMAGE_LATEST
    ]
  )
  cache-to = concat(
    USE_REGISTRY_CACHE ? [
      "type=registry,ref=${VEGITO_DOCKER_DEBIAN_PROJECT_IMAGE_REGISTRY_CACHE},mode=max"
    ] : [],
    ENABLE_LOCAL_CACHE ? [
      VEGITO_DOCKER_DEBIAN_PROJECT_IMAGE_DOCKER_BUILDX_CACHE_WRITE_LATEST
    ] : [],
    [
      "type=inline"
    ]
  )
  platforms = platforms
}

target "vegito-debian-vault-project-golang-docker" {
  inherits = ["vegito-debian-vault"]
  contexts = {
    debian        = "target:vegito-debian-project-golang-docker"
  }
  tags = [
    VEGITO_DOCKER_DEBIAN_VAULT_PROJECT_IMAGE_VERSION,
    VEGITO_DOCKER_DEBIAN_VAULT_PROJECT_IMAGE_LATEST,
  ]
}

target "vegito-debian-vault" {
  inherits = ["vegito-debian-vault-base"]
  contexts = {
    debian        = "target:vegito-debian"
  }
  tags = [
    VEGITO_DOCKER_DEBIAN_PROJECT_IMAGE_LATEST,
    VEGITO_DOCKER_DEBIAN_PROJECT_IMAGE_VERSION
  ]
  cache-from = concat(
    USE_REGISTRY_CACHE ? [
      "type=registry,ref=${VEGITO_DOCKER_DEBIAN_PROJECT_IMAGE_REGISTRY_CACHE}",
      "type=registry,ref=${VEGITO_DOCKER_DEBIAN_IMAGE_REGISTRY_CACHE}"
    ] : [],
    ENABLE_LOCAL_CACHE ? [
      VEGITO_DOCKER_DEBIAN_PROJECT_IMAGE_DOCKER_BUILDX_LOCAL_CACHE_READ_LATEST
    ] : [],
    [
      VEGITO_DOCKER_DEBIAN_PROJECT_IMAGE_LATEST,
      VEGITO_DOCKER_DEBIAN_IMAGE_LATEST
    ]
  )
  cache-to = concat(
    ENABLE_LOCAL_CACHE ? [
      VEGITO_DOCKER_DEBIAN_PROJECT_IMAGE_DOCKER_BUILDX_CACHE_WRITE_LATEST,
    ] : []
  )
}
