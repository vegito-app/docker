variable "VEGITO_DOCKER_TEMURIN_IMAGE_LATEST" {
  default = "${VEGITO_DOCKER_HUB_IMAGE_BASE}/temurin:latest"
}

variable "VEGITO_DOCKER_TEMURIN_IMAGE_VERSION" {
  default = "${VEGITO_DOCKER_HUB_IMAGE_BASE}/temurin:${VERSION}"
}

target "vegito-dockerhub-temurin-base" {
  context    = VEGITO_DOCKER_IO_HUB_DIR
  dockerfile = "temurin.Dockerfile"
}

group "vegito-dockerhub-temurin-ci" {
  targets = [
    "vegito-dockerhub-temurin-version-ci",
    "vegito-dockerhub-temurin-latest-ci",
  ]
}

target "vegito-dockerhub-temurin-version-ci" {

  tags = [
    VEGITO_DOCKER_TEMURIN_IMAGE_VERSION,
  ]
  inherits  = ["vegito-dockerhub-temurin-base"]
  platforms = platforms
}

target "vegito-dockerhub-temurin-latest-ci" {
  tags = [
    VEGITO_DOCKER_TEMURIN_IMAGE_LATEST,
  ]
  inherits  = ["vegito-dockerhub-temurin-base"]
  platforms = platforms
}

target "vegito-dockerhub-temurin" {
  tags = [
    VEGITO_DOCKER_TEMURIN_IMAGE_VERSION,
    VEGITO_DOCKER_TEMURIN_IMAGE_LATEST,
  ]
  inherits = ["vegito-dockerhub-temurin-base"]
}
