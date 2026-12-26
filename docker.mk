export VEGITO_DOCKER_DIR ?= $(CURDIR)

export VEGITO_DOCKER_ALPINE_DIR ?= $(VEGITO_DOCKER_DIR)/alpine
export VEGITO_DOCKER_DEBIAN_DIR ?= $(VEGITO_DOCKER_DIR)/debian
export VEGITO_DOCKER_IO_DIR     ?= $(VEGITO_DOCKER_DIR)/docker.io

# Custom values: gcr, dockerhub, lab (space separed)
export VEGITO_DOCKER_REGISTRIES ?= lab

include $(VEGITO_DOCKER_DIR)/lab.mk
include $(VEGITO_DOCKER_DIR)/docker.io/docker.mk

# Always use helpers from the current source checkout.
VEGITO_DOCKER_HELPER_INSTALL_DIR := $(VEGITO_DOCKER_DIR)/debian/docker/bin

export PATH := $(VEGITO_DOCKER_DIR)/bin:$(PATH)

export VEGITO_DOCKER_BUILDKITD_ARM64_CONFIG ?= \
	$(VEGITO_DOCKER_DIR)/buildkitd-arm64.toml

export VEGITO_DOCKER_BUILDX_NAME ?= vegito-project-builder

include $(VEGITO_DOCKER_DIR)/docker-helper.mk

VEGITO_DOCKER_BUILDX_BAKE ?= \
	docker buildx bake \
	--builder $(VEGITO_DOCKER_BUILDX_NAME) \
	-f $(VEGITO_DOCKER_DIR)/docker-bake.hcl \
	-f $(VEGITO_DOCKER_IO_DIR)/docker-bake.hcl \
	$(VEGITO_DOCKER_IO_HUB_BUILDX_BAKE_TARGETS:%=-f $(VEGITO_DOCKER_IO_DIR)/%.docker-bake.hcl) \
	-f $(VEGITO_DOCKER_ALPINE_DIR)/docker-bake.hcl \
	-f $(VEGITO_DOCKER_DEBIAN_DIR)/docker-bake.hcl \
	-f $(VEGITO_DOCKER_DEBIAN_DIR)/trixie.docker-bake.hcl \
	-f $(VEGITO_DOCKER_DEBIAN_DIR)/docker/dockerd/docker-bake.hcl \
	-f $(VEGITO_DOCKER_DEBIAN_DIR)/docker/dockerd/trixie.docker-bake.hcl \
	-f $(VEGITO_DOCKER_DEBIAN_DIR)/java/docker-bake.hcl \
	-f $(VEGITO_DOCKER_DEBIAN_DIR)/java/trixie.docker-bake.hcl \
	-f $(VEGITO_DOCKER_DEBIAN_DIR)/vault/docker-bake.hcl \
	-f $(VEGITO_DOCKER_DEBIAN_DIR)/vault/trixie.docker-bake.hcl \
	$(VEGITO_DOCKER_DEBIAN_BUNDLE_BUILDX_BAKE_TARGETS:%=-f $(VEGITO_DOCKER_DEBIAN_DIR)/bundle/%/docker-bake.hcl) \
	$(VEGITO_DOCKER_DEBIAN_BUNDLE_BUILDX_BAKE_TARGETS:%=-f $(VEGITO_DOCKER_DEBIAN_DIR)/bundle/%/trixie.docker-bake.hcl) \
	$(VEGITO_DOCKER_DEBIAN_BUNDLE_PROJECT_BUILDX_BAKE_TARGETS:%=-f $(VEGITO_DOCKER_DEBIAN_DIR)/bundle/project/%/docker-bake.hcl) \
	$(VEGITO_DOCKER_DEBIAN_BUNDLE_PROJECT_BUILDX_BAKE_TARGETS:%=-f $(VEGITO_DOCKER_DEBIAN_DIR)/bundle/project/%/trixie.docker-bake.hcl) \
	$(VEGITO_DOCKER_DEBIAN_BUILDX_BAKE_BASE_TARGETS:%=-f $(VEGITO_DOCKER_DEBIAN_DIR)/%/docker-bake.hcl) \
	$(VEGITO_DOCKER_DEBIAN_BUILDX_BAKE_BASE_TARGETS:%=-f $(VEGITO_DOCKER_DEBIAN_DIR)/%/trixie.docker-bake.hcl) \
	$(VEGITO_DOCKER_DEBIAN_GOLANG_BUILDX_BAKE_TARGETS:%=-f $(VEGITO_DOCKER_DEBIAN_DIR)/golang/%/docker-bake.hcl) \
	$(VEGITO_DOCKER_DEBIAN_GOLANG_BUILDX_BAKE_TARGETS:%=-f $(VEGITO_DOCKER_DEBIAN_DIR)/golang/%/trixie.docker-bake.hcl) \
	$(VEGITO_DOCKER_DEBIAN_VSCODE_BUILDX_BAKE_TARGETS:%=-f $(VEGITO_DOCKER_DEBIAN_DIR)/vscode/%/docker-bake.hcl) \
	$(VEGITO_DOCKER_DEBIAN_VSCODE_BUILDX_BAKE_TARGETS:%=-f $(VEGITO_DOCKER_DEBIAN_DIR)/vscode/%/trixie.docker-bake.hcl)

docker-buildx-bake-target-keys-graph:
	$(VEGITO_DOCKER_BUILDX_BAKE) --print vegito-trixie-debian-project-obs-vscode-golang-ai-dockerd  
.PHONY: docker-buildx-bake-target-keys-graph

vegito-docker-gcr-login: gcloud-auth-docker
	@echo "Logging into $(GOOGLE_CLOUD_PROJECT_DOCKER_REGISTRY)"
	@docker login $(GOOGLE_CLOUD_PROJECT_DOCKER_REGISTRY)
.PHONY: vegito-docker-gcr-login

vegito-docker-login: $(VEGITO_DOCKER_REGISTRIES:%=vegito-docker-%-login)
	@echo "🔐 Logged into: $(VEGITO_DOCKER_REGISTRIES)"
.PHONY: vegito-docker-login

vegito-docker-sock:
	@echo "🔨  Enabling docker.sock"
	@sudo chmod o+rw /var/run/docker.sock
.PHONY: vegito-docker-sock

vegito-docker-clean: 
	@echo "🧹 Cleaning up Docker..."
	@docker system prune --all --force
.PHONY: vegito-docker-clean

# Groups are used to manage the build process. 
# If an image is built in a group, all images in that group are built together.
VEGITO_DOCKER_BUILDX_BAKE_TARGETS_BUILD_GROUPS ?= \
  dockerhub \
  runners

# Build all images (dev)
# In this variant, images are built and loaded into the local Docker daemon.
# The build does not push images to a remote registry.
vegito-docker-images: $(VEGITO_DOCKER_BUILDX_BAKE_TARGETS_BUILD_GROUPS:%=%-docker-images)
.PHONY: vegito-docker-images

$(VEGITO_DOCKER_BUILDX_BAKE_TARGETS_BUILD_GROUPS:%=%-docker-images): vegito-docker-buildx-setup
	@$(VEGITO_DOCKER_BUILDX_BAKE) --print $(@:%-docker-images=%)
	@$(VEGITO_DOCKER_BUILDX_BAKE) --load $(@:%-docker-images=%)
.PHONY: $(VEGITO_DOCKER_BUILDX_BAKE_TARGETS_BUILD_GROUPS:%=%-docker-images)

vegito-docker-images-multi-registry-release: $(VEGITO_DOCKER_REGISTRIES:%=vegito-docker-images-%-release)
	@echo "✅ DevBuilt local images tagged for all registries successfully. No push performed."
.PHONY: vegito-docker-images-multi-registry-release

vegito-docker-images-gcr-release: vegito-docker-images-release
.PHONY: vegito-docker-images-gcr-release

# Build all images (CI)
# In this variant, images are built and pushed to the remote registry.
vegito-docker-images-ci: $(VEGITO_DOCKER_BUILDX_BAKE_TARGETS_BUILD_GROUPS:%=%-docker-images-ci)
.PHONY: vegito-docker-images-ci

$(VEGITO_DOCKER_BUILDX_BAKE_TARGETS_BUILD_GROUPS:%=%-docker-images-ci): vegito-docker-buildx-setup
	@$(VEGITO_DOCKER_BUILDX_BAKE) --print $(@:%-docker-images-ci=%-ci)
	@$(VEGITO_DOCKER_BUILDX_BAKE) --push $(@:%-docker-images-ci=%-ci)
.PHONY: $(VEGITO_DOCKER_BUILDX_BAKE_TARGETS_BUILD_GROUPS:%=%-docker-images-ci)

vegito-docker-images-multi-registry-release-ci: $(VEGITO_DOCKER_REGISTRIES:%=vegito-docker-images-%-release-ci)
	@echo "✅ CI Built and pushed images to all registries successfully."
.PHONY: vegito-docker-images-multi-registry-release-ci

vegito-docker-images-gcr-release-ci: vegito-docker-images-release-ci
.PHONY: vegito-docker-gcr-images-ci

vegito-docker-group-tags-list-ci: $(VEGITO_DOCKER_BUILDX_BAKE_TARGETS_BUILD_GROUPS:%=%-docker-group-tags-list-ci)
.PHONY: vegito-docker-group-tags-list-ci

$(VEGITO_DOCKER_BUILDX_BAKE_TARGETS_BUILD_GROUPS:%=%-docker-group-tags-list-ci):
	@$(VEGITO_DOCKER_BUILDX_BAKE) --print $(@:%-docker-group-tags-list-ci=%-ci) | jq -r '.target | to_entries[] | .value.tags[]'
.PHONY: $(VEGITO_DOCKER_BUILDX_BAKE_TARGETS_BUILD_GROUPS:%=%-docker-group-tags-list-ci)


VEGITO_DOCKER_BAKE_RELEASE_MD ?= docker-bake-release-md
VEGITO_DOCKER_BAKE_GRAPHS_DIR ?= docker-graphs

export VEGITO_DOCKER_BAKE_SMALL_LAYOUT ?= dot
export VEGITO_DOCKER_BAKE_LARGE_LAYOUT ?= packed

vegito-docker-buildx-tags-list-ci-md:
	@echo "### 🐳 Docker Release Image Tags (excluding latest):"
	@echo ""
	@set -eu; \
	tmpdir=$$(mktemp -d); \
	trap 'rm -rf -- "$$tmpdir"' EXIT; \
	for group in $(VEGITO_DOCKER_BUILDX_BAKE_TARGETS_BUILD_GROUPS); do \
		json="$$tmpdir/bake.json"; \
		$(VEGITO_DOCKER_BUILDX_BAKE) --print "$$group-ci" > "$$json"; \
		VERSION="$(VERSION)" \
			$(VEGITO_DOCKER_BAKE_RELEASE_MD) \
				"$$group" \
				"$$json" \
				"$(VEGITO_DOCKER_BAKE_GRAPHS_DIR)"; \
	done
.PHONY: vegito-docker-buildx-tags-list-ci-md

docker-tags-md-ci: vegito-docker-buildx-tags-list-ci-md
.PHONY: docker-tags-md-ci

VEGITO_DOCKER_DEBIAN_DIR ?= $(VEGITO_DOCKER_DIR)/debian

VEGITO_DOCKER_DEBIAN_BUILDX_BAKE_BASE_TARGETS ?= \
 docker \
 flutter \
 golang \
 kubernetes \
 nodejs \
 obs \
 python \
 robotframework \
 rust \
 terraform \
 vscode

VEGITO_DOCKER_DEBIAN_BUNDLE_BUILDX_BAKE_TARGETS ?= \
 ai \
 desktop-x \
 project

VEGITO_DOCKER_DEBIAN_BUNDLE_PROJECT_BUILDX_BAKE_TARGETS ?= \
  docker \
  kubernetes \
  golang \
  nodejs \
  obs \
  terraform \
  vscode

VEGITO_DOCKER_DEBIAN_VSCODE_BUILDX_BAKE_TARGETS ?= \
 ai \
 desktop-x \
 golang

VEGITO_DOCKER_DEBIAN_GOLANG_BUILDX_BAKE_TARGETS ?= \
 ai

VEGITO_DOCKER_DEBIAN_BUILDX_BAKE_TARGETS ?= \
  debian \
  debian-all \
  debian-desktop-x-vscode-golang-ai-dockerd \
  debian-golang-docker \
  debian-golang-dockerd \
  debian-terraform-golang-docker \
  debian-obs-vscode-golang-ai-dockerd \
  debian-project-golang-ai-dockerd \
  debian-project-golang-desktop-x \
  debian-project-golang-docker \
  debian-project-golang-docker-desktop-x \
  debian-project-obs-vscode-desktop-x-golang-ai-dockerd \
  debian-project-terraform-golang-docker \
  debian-vscode-golang-ai-dockerd \
  debian-golang-ai-dockerd \
  debian-ai-dockerd \
  debian-python-dockerd \
  debian-dockerd \
  debian-project-vscode-golang-ai-dockerd \
  debian-project-docker-terraform \
  debian-terraform-dockerd \
  debian-vault \
  debian-vault-project-golang-docker \
  $(VEGITO_DOCKER_DEBIAN_BUILDX_BAKE_BASE_TARGETS:%=debian-%) \
  $(VEGITO_DOCKER_DEBIAN_BUILDX_BAKE_BASE_TARGETS:%=debian-%-ai) \
  $(VEGITO_DOCKER_DEBIAN_BUILDX_BAKE_BASE_TARGETS:%=debian-%-desktop-x) \
  $(VEGITO_DOCKER_DEBIAN_BUILDX_BAKE_BASE_TARGETS:%=debian-%-docker-desktop-x) \
  $(VEGITO_DOCKER_DEBIAN_BUILDX_BAKE_BASE_TARGETS:%=debian-%-dockerd-ai) \
  $(VEGITO_DOCKER_DEBIAN_BUILDX_BAKE_BASE_TARGETS:%=debian-%-docker-project) \
  $(VEGITO_DOCKER_DEBIAN_BUILDX_BAKE_BASE_TARGETS:%=debian-%-flutter-desktop-x) \
  $(VEGITO_DOCKER_DEBIAN_BUILDX_BAKE_BASE_TARGETS:%=debian-%-flutter-ai) \
  $(VEGITO_DOCKER_DEBIAN_BUILDX_BAKE_BASE_TARGETS:%=debian-%-flutter-project) \
  $(VEGITO_DOCKER_DEBIAN_BUILDX_BAKE_BASE_TARGETS:%=debian-%-project) \
  $(VEGITO_DOCKER_DEBIAN_BUNDLE_BUILDX_BAKE_TARGETS:%=debian-%) \
  $(VEGITO_DOCKER_DEBIAN_BUNDLE_PROJECT_BUILDX_BAKE_TARGETS:%=debian-project-%)

VEGITO_DOCKER_TRIXIE_DEBIAN_BUILDX_BAKE_TARGETS ?= \
  trixie-debian-java \
  $(VEGITO_DOCKER_DEBIAN_BUILDX_BAKE_TARGETS:%=trixie-%)

VEGITO_DOCKER_IO_HUB_BUILDX_BAKE_TARGETS ?= \
  debian \
  debian-trixie \
  golang-alpine \
  golang-debian \
  debian-trixie-golang \
  dind-rootless \
  temurin \
  rust-alpine

VEGITO_DOCKER_BUILDX_BAKE_TARGETS = \
  $(VEGITO_DOCKER_DEBIAN_BUILDX_BAKE_TARGETS) \
  $(VEGITO_DOCKER_TRIXIE_DEBIAN_BUILDX_BAKE_TARGETS) \
  $(VEGITO_DOCKER_IO_HUB_BUILDX_BAKE_TARGETS:%=dockerhub-%)

vegito-docker-hub-images-update:	
	@$(VEGITO_DOCKER_BUILDX_BAKE) --print dockerhub-ci
	@$(VEGITO_DOCKER_BUILDX_BAKE) --push dockerhub-ci
.PHONY: vegito-docker-hub-images-update

$(VEGITO_DOCKER_BUILDX_BAKE_TARGETS:%=vegito-docker-%-images-update-local):
	@$(VEGITO_DOCKER_BUILDX_BAKE) --print $(@:vegito-docker-%-images-update-local=vegito-%)
	@$(VEGITO_DOCKER_BUILDX_BAKE) --load $(@:vegito-docker-%-images-update-local=vegito-%)
.PHONY: $(VEGITO_DOCKER_BUILDX_BAKE_TARGETS:%=vegito-docker-%-images-update-local)

$(VEGITO_DOCKER_BUILDX_BAKE_TARGETS:%=vegito-docker-%-images-update):
	@$(VEGITO_DOCKER_BUILDX_BAKE) --print $(@:vegito-docker-%-images-update=vegito-%-ci)
	@$(VEGITO_DOCKER_BUILDX_BAKE) --push $(@:vegito-docker-%-images-update=vegito-%-ci)
.PHONY: $(VEGITO_DOCKER_BUILDX_BAKE_TARGETS:%=vegito-docker-%-images-update)

vegito-docker-images-release:
	@$(VEGITO_DOCKER_BUILDX_BAKE) --print release
	@$(VEGITO_DOCKER_BUILDX_BAKE) --load release
.PHONY: vegito-docker-images-release

vegito-docker-images-release-ci:
	@$(VEGITO_DOCKER_BUILDX_BAKE) --print release-ci
	@$(VEGITO_DOCKER_BUILDX_BAKE) --push release-ci
.PHONY: vegito-docker-images-release-ci

vegito-docker-clean-all:
	@$(MAKE) -j \
	  vegito-docker-clean \
	  vegito-docker-buildx-clean \
	  vegito-docker-buildx-cache-clean
.PHONY: vegito-docker-clean-all
 
 