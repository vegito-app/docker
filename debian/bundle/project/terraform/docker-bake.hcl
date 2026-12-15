
variable "VEGITO_DOCKER_DEBIAN_PROJECT_GOLANG_DOCKER_TERRAFORM_IMAGE_REGISTRY_CACHE" {
  default = "${VEGITO_DOCKER_CACHE_IMAGES_BASE}/vegito-debian-project-terraform-golang-docker"
}

variable "VEGITO_DOCKER_DEBIAN_PROJECT_GOLANG_DOCKER_TERRAFORM_IMAGE_DOCKER_BUILDX_LOCAL_CACHE_VERSION" {
  default = "${VEGITO_DOCKER_BUILDX_LOCAL_CACHE_DIR}/trixie-debian-project-terraform-golang-docker-version"
}

variable "VEGITO_DOCKER_DEBIAN_PROJECT_GOLANG_DOCKER_TERRAFORM_IMAGE_DOCKER_BUILDX_LOCAL_CACHE_LATEST" {
  default = "${VEGITO_DOCKER_BUILDX_LOCAL_CACHE_DIR}/trixie-debian-project-terraform-golang-docker-latest"
}

variable "VEGITO_DOCKER_DEBIAN_PROJECT_GOLANG_DOCKER_TERRAFORM_IMAGE_DOCKER_BUILDX_CACHE_WRITE_VERSION" {
  description = "local write cache for vegito-debian-project-terraform-golang-docker version image build"
  default     = "type=local,mode=max,dest=${VEGITO_DOCKER_DEBIAN_PROJECT_GOLANG_DOCKER_TERRAFORM_IMAGE_DOCKER_BUILDX_LOCAL_CACHE_VERSION}"
}

variable "VEGITO_DOCKER_DEBIAN_PROJECT_GOLANG_DOCKER_TERRAFORM_IMAGE_DOCKER_BUILDX_CACHE_WRITE_LATEST" {
  description = "local write cache for vegito-debian-project-terraform-golang-docker latest image build"
  default     = "type=local,mode=max,dest=${VEGITO_DOCKER_DEBIAN_PROJECT_GOLANG_DOCKER_TERRAFORM_IMAGE_DOCKER_BUILDX_LOCAL_CACHE_LATEST}"
}

variable "VEGITO_DOCKER_DEBIAN_PROJECT_GOLANG_DOCKER_TERRAFORM_IMAGE_DOCKER_BUILDX_LOCAL_CACHE_READ_VERSION" {
  description = "local read cache for vegito-debian-project-terraform-golang-docker version image build (cannot be used before first write)"
  default     = "type=local,src=${VEGITO_DOCKER_DEBIAN_PROJECT_GOLANG_DOCKER_TERRAFORM_IMAGE_DOCKER_BUILDX_LOCAL_CACHE_VERSION}"
}

variable "VEGITO_DOCKER_DEBIAN_PROJECT_GOLANG_DOCKER_TERRAFORM_IMAGE_DOCKER_BUILDX_LOCAL_CACHE_READ_LATEST" {
  description = "local read cache for vegito-debian-project-terraform-golang-docker latest image build (cannot be used before first write)"
  default     = "type=local,src=${VEGITO_DOCKER_DEBIAN_PROJECT_GOLANG_DOCKER_TERRAFORM_IMAGE_DOCKER_BUILDX_LOCAL_CACHE_LATEST}"
}

variable "VEGITO_DOCKER_DEBIAN_PROJECT_GOLANG_DOCKER_TERRAFORM_IMAGE_LATEST" {
  default = "${VEGITO_DOCKER_PUBLIC_IMAGES_BASE_NAME}:trixie-debian-project-terraform-golang-docker-latest"
}

variable "VEGITO_DOCKER_DEBIAN_PROJECT_GOLANG_DOCKER_TERRAFORM_IMAGE_VERSION" {
  default = "${VEGITO_DOCKER_PUBLIC_IMAGES_BASE_NAME}:trixie-debian-project-terraform-golang-docker-${VERSION}"
}

group "vegito-debian-project-terraform-golang-docker-ci" {
  description = "Build and push Project Golang Docker Desktop X images"
  targets = [
    "vegito-debian-project-terraform-golang-docker-version-ci",
    "vegito-debian-project-terraform-golang-docker-latest-ci",
  ]
}

target "vegito-debian-project-terraform-golang-docker-version-ci" {
  inherits = ["vegito-debian-project-base"]
  contexts = {
    debian = "target:vegito-debian-terraform-golang-docker-version-ci"
    debian-golang = "docker-image://${VEGITO_DOCKER_HUB_GOLANG_DEBIAN_IMAGE_VERSION}"
  }
  tags = [
    VEGITO_DOCKER_DEBIAN_PROJECT_GOLANG_DOCKER_TERRAFORM_IMAGE_VERSION,
  ]
  cache-from = concat(
    USE_REGISTRY_CACHE ? [
      "type=registry,ref=${VEGITO_DOCKER_DEBIAN_PROJECT_GOLANG_DOCKER_TERRAFORM_IMAGE_REGISTRY_CACHE}",
    ] : [],
    ENABLE_LOCAL_CACHE ? [
      VEGITO_DOCKER_DEBIAN_PROJECT_GOLANG_DOCKER_TERRAFORM_IMAGE_DOCKER_BUILDX_LOCAL_CACHE_READ_VERSION
    ] : [],
    [
      VEGITO_DOCKER_DEBIAN_PROJECT_GOLANG_DOCKER_TERRAFORM_IMAGE_LATEST
    ]
  )
  cache-to = concat(
    ENABLE_LOCAL_CACHE ? [
      VEGITO_DOCKER_DEBIAN_PROJECT_GOLANG_DOCKER_TERRAFORM_IMAGE_DOCKER_BUILDX_CACHE_WRITE_VERSION
    ] : []
  )
  platforms = platforms
}

target "vegito-debian-project-terraform-golang-docker-latest-ci" {
  inherits = ["vegito-debian-project-base"]
  contexts = {
    debian = "target:vegito-debian-terraform-golang-docker-latest-ci"
    debian-golang = "docker-image://${VEGITO_DOCKER_HUB_GOLANG_DEBIAN_IMAGE_LATEST}"
  }
  tags = [
    VEGITO_DOCKER_DEBIAN_PROJECT_GOLANG_DOCKER_TERRAFORM_IMAGE_LATEST,
  ]
  cache-from = concat(
    USE_REGISTRY_CACHE ? [
      "type=registry,ref=${VEGITO_DOCKER_DEBIAN_PROJECT_GOLANG_DOCKER_TERRAFORM_IMAGE_REGISTRY_CACHE}",
    ] : [],
    ENABLE_LOCAL_CACHE ? [
      VEGITO_DOCKER_DEBIAN_PROJECT_GOLANG_DOCKER_TERRAFORM_IMAGE_DOCKER_BUILDX_LOCAL_CACHE_READ_LATEST
    ] : [],
    [
      VEGITO_DOCKER_DEBIAN_PROJECT_GOLANG_DOCKER_TERRAFORM_IMAGE_LATEST,
    ]
  )
  cache-to = concat(
    USE_REGISTRY_CACHE ? [
      "type=registry,ref=${VEGITO_DOCKER_DEBIAN_PROJECT_GOLANG_DOCKER_TERRAFORM_IMAGE_REGISTRY_CACHE},mode=max"
    ] : [],
    ENABLE_LOCAL_CACHE ? [
      VEGITO_DOCKER_DEBIAN_PROJECT_GOLANG_DOCKER_TERRAFORM_IMAGE_DOCKER_BUILDX_CACHE_WRITE_LATEST
    ] : [],
    [
      "type=inline"
    ]
  )
  platforms = platforms
}

target "vegito-debian-project-terraform-golang-docker" {

  inherits = ["vegito-debian-project-base"]
  contexts = {
    debian = "target:vegito-debian-terraform-golang-docker-version-ci"
    debian-golang = "docker-image://${VEGITO_DOCKER_HUB_GOLANG_DEBIAN_IMAGE_VERSION}"
  }
  tags = [
    VEGITO_DOCKER_DEBIAN_PROJECT_GOLANG_DOCKER_TERRAFORM_IMAGE_LATEST,
    VEGITO_DOCKER_DEBIAN_PROJECT_GOLANG_DOCKER_TERRAFORM_IMAGE_VERSION,
  ]
  cache-from = concat(
    USE_REGISTRY_CACHE ? [
      "type=registry,ref=${VEGITO_DOCKER_DEBIAN_PROJECT_GOLANG_DOCKER_TERRAFORM_IMAGE_REGISTRY_CACHE}",
    ] : [],
    ENABLE_LOCAL_CACHE ? [
      VEGITO_DOCKER_DEBIAN_PROJECT_GOLANG_DOCKER_TERRAFORM_IMAGE_DOCKER_BUILDX_LOCAL_CACHE_READ_LATEST
    ] : [],
    [
      VEGITO_DOCKER_DEBIAN_PROJECT_GOLANG_DOCKER_TERRAFORM_IMAGE_LATEST,
    ]
  )
  cache-to = concat(
    ENABLE_LOCAL_CACHE ? [
      VEGITO_DOCKER_DEBIAN_PROJECT_GOLANG_DOCKER_TERRAFORM_IMAGE_DOCKER_BUILDX_CACHE_WRITE_LATEST
    ] : []
  )
}