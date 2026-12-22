target "vegito-debian-java-base" {
  context = "${VEGITO_DOCKER_DEBIAN_DIR}/java"
  contexts = {
    temurin = "docker-image://${VEGITO_DOCKER_TEMURIN_IMAGE_VERSION}"
  }
}
