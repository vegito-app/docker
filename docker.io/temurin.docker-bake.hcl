variable "VEGITO_DOCKER_HUB_TEMURIN_IMAGE" {
  default = "${VEGITO_DOCKER_HUB_IMAGE_BASE}/temurin:25-jdk-noble"
}

target "vegito-dockerhub-temurin" {
  context    = VEGITO_DOCKER_IO_HUB_DIR
  dockerfile = "temurin.Dockerfile"
  tags       = [VEGITO_DOCKER_HUB_TEMURIN_IMAGE]
}

# Explicit multi-platform mirror refresh, independent of application releases.
target "vegito-dockerhub-temurin-ci" {
  inherits  = ["vegito-dockerhub-temurin"]
  platforms = platforms
}
