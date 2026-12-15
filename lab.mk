VEGITO_LAB_DOCKER_REGISTRIES ?= public private cache 

vegito-docker-lab-login: $(VEGITO_LAB_DOCKER_REGISTRIES:%=vegito-docker-%-lab-login)
	@echo "Logged into Vegito lab Docker registry internally not required"
.PHONY: vegito-docker-lab-login
#
$(VEGITO_LAB_DOCKER_REGISTRIES:%=vegito-docker-%-lab-login):
	@echo "Logging into Vegito lab '$(@:vegito-docker-%-lab-login=%)' Docker registry internally not required"
#	@printf '%s' "$$VEGITO_LAB_REGISTRY_PASSWORD" | docker login registry-$(@:vegito-docker-%-lab-login=%).vegito.app \
	  --username "$$VEGITO_LAB_REGISTRY_USERNAME" \
	  --password-stdin
.PHONY: $(VEGITO_LAB_DOCKER_REGISTRIES:%=vegito-docker-%-lab-login)

export VEGITO_LAB_REGISTRY_PUBLIC ?= registry-public.vegito.app
export VEGITO_LAB_REGISTRY_PRIVATE ?= registry-private.vegito.app
export VEGITO_LAB_REGISTRY_CACHE ?= registry-cache.vegito.app

vegito-docker-images-lab-release: vegito-docker-images-release
.PHONY: vegito-docker-images-lab-release

vegito-docker-images-lab-release-ci: vegito-docker-images-release-ci
.PHONY: vegito-docker-images-lab-release-ci