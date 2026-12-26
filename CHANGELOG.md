# Changelog

All notable changes to this project will be documented in this file. See [standard-version](https://github.com/conventional-changelog/standard-version) for commit guidelines.

### [0.0.63](https://github.com/vegito-app/docker/compare/v0.0.62...v0.0.63) (2026-12-26)


### Features

* **release:** add Node.js Docker target to release configurations ([3fdf9fc](https://github.com/vegito-app/docker/commit/3fdf9fc855a4fc0de861c84aa9071f48fbccb5b1))


### Bug Fixes

* **bake:** compose Node.js project Docker targets from project-docker graph ([842eeb4](https://github.com/vegito-app/docker/commit/842eeb4112a7720007701fa591886d9f65dedb95))
* **bake:** supply named Go builder context for Bookworm Node.js latest ([966cdfa](https://github.com/vegito-app/docker/commit/966cdfa740330f81fc9caead0b039d8bc4a7a96d))
* **bake:** use project distribution as base for Bookworm Node.js targets ([3f039ce](https://github.com/vegito-app/docker/commit/3f039ce53e1f2139018db0c79ed20ac797b3a131))

### [0.0.62](https://github.com/vegito-app/docker/compare/v0.0.61...v0.0.62) (2026-12-26)


### Bug Fixes

* **container-install:** update script permissions to make it executable ([2f1f5f1](https://github.com/vegito-app/docker/commit/2f1f5f1b60c16a7b5b523fa0430d2fa3006233fb))
* **project:** migrate pre-existing SSH directory safely before linking persistence ([910e97c](https://github.com/vegito-app/docker/commit/910e97c97f793ab8390e95d82d30733c03913040))

### [0.0.61](https://github.com/vegito-app/docker/compare/v0.0.60...v0.0.61) (2026-12-23)


### Features

* **container-install:** set default OLLAMA_HOST environment variable ([03ab4fa](https://github.com/vegito-app/docker/commit/03ab4faf1e6fa0c4d867bc9aad9a2cc036438a72))
* **docker-bake:** mettre à jour les variables d'image pour les cibles Golang, DIND rootless et Temurin ([5f1086e](https://github.com/vegito-app/docker/commit/5f1086ec2858284b1db5d6fa96a5fdcec05a95a8))
* **java:** mirror Temurin 25 and build private Trixie Java images for vegito-local ([e63e21b](https://github.com/vegito-app/docker/commit/e63e21bdbf80d3774847c637e90f49df317c8e38))


### Bug Fixes

* **desktop-x:** install standalone clipboard commands ([8af58ce](https://github.com/vegito-app/docker/commit/8af58cefddea4b74e4cc9235345f3ee125c61920))
* **docker-bake:** update cache tags to use VEGITO_DOCKER_DEBIAN_IMAGE_VERSION ([25b6f91](https://github.com/vegito-app/docker/commit/25b6f91c60d5d26e056e40d199b0208572140d31))

### [0.0.60](https://github.com/vegito-app/docker/compare/v0.0.59...v0.0.60) (2026-12-19)


### Bug Fixes

* **build:** corriger la logique d'activation des builders ARM et des graphiques Docker publics ([5737b10](https://github.com/vegito-app/docker/commit/5737b102ea6673a0e74e694ba4ee84e61e6eb404))
* **ci:** supprimer une cible obsolète dans le groupe vegito-local-ci ([3713214](https://github.com/vegito-app/docker/commit/3713214cf569ff95da2d6e15d63c27b8028e0c10))
* **docker:** mettre à jour la version d'ollama à 0.40.24 ([9a2a836](https://github.com/vegito-app/docker/commit/9a2a8362eb09db1fe9db2a715bfc096dad0a2afd))
* **ssh:** corriger la gestion des répertoires SSH persistants et simplifier la logique de migration ([2626a0f](https://github.com/vegito-app/docker/commit/2626a0fb18e35650b48c8bd68ba26499470b8b33))

### [0.0.59](https://github.com/vegito-app/docker/compare/v0.0.58...v0.0.59) (2026-12-18)


### Features

* **docker:** ajouter des scripts pour la génération de graphes et la publication de versions ([bae4e97](https://github.com/vegito-app/docker/commit/bae4e97a0f0e79d9c36241a4dbfd8b8972f0fd39))
* **docker:** améliorer la gestion des liens symboliques pour le répertoire SSH persistant ([5cb2b28](https://github.com/vegito-app/docker/commit/5cb2b28a9edda766c7d3e53791869102b9dfffc2))


### Bug Fixes

* **release:** render external Bake image contexts in docker-bake-dot ([da62af4](https://github.com/vegito-app/docker/commit/da62af4370b6229fad6593d07a2c6dfa8be17a4c))

### [0.0.58](https://github.com/vegito-app/docker/compare/v0.0.57...v0.0.58) (2026-12-16)


### Features

* **docker:** ajouter des scripts pour générer des graphes de cuisson ([2547adb](https://github.com/vegito-app/docker/commit/2547adb6241b1e92933762000fdfb152852cf4bf))
* **docker:** ajouter des scripts pour générer des graphes de cuisson ([d3ae266](https://github.com/vegito-app/docker/commit/d3ae2664ccd465c7b77d9e1acc83e72634334660))
* **docker:** ajouter la génération de documentation de version Docker et téléchargement des artefacts ([0b63312](https://github.com/vegito-app/docker/commit/0b63312662db9e1af49dcd73dee3363c3ef96beb))
* **docker:** mettre à jour le workflow de publication pour inclure la génération de la documentation et le téléchargement des artefacts ([a34440b](https://github.com/vegito-app/docker/commit/a34440b9d77c11ed50669ab405388fdc435cde68))

### [0.0.57](https://github.com/vegito-app/docker/compare/v0.0.56...v0.0.57) (2026-12-16)


### Features

* **docker:** ajouter des scripts pour la gestion des clés SSH et de l'agent SSH ([da2e065](https://github.com/vegito-app/docker/commit/da2e065de9b015133ba21728fc2ae267e020996f))
* **docker:** ajouter un script pour la persistance de la configuration SSH ([93cddf3](https://github.com/vegito-app/docker/commit/93cddf36e67e6a193c5f1d6cc0b1589513e614f6))

### [0.0.56](https://github.com/vegito-app/docker/compare/v0.0.55...v0.0.56) (2026-12-15)


### Features

* **docker:** ajouter des scripts et des variables pour la gestion des helpers Docker ([3726e31](https://github.com/vegito-app/docker/commit/3726e310f3268dd0a6c665a66a061063f1999d50))
* **docker:** ajouter la configuration Buildx et les variables de dépôt Docker ([ff651c8](https://github.com/vegito-app/docker/commit/ff651c80eb41236449a2adb2df68ac4835afbb78))
* **docker:** ajouter un script pour mettre à jour les helpers Docker dans les runners GitHub Actions ([7e75a4b](https://github.com/vegito-app/docker/commit/7e75a4bff0c4cd1ab09f38aaead7ab9ca20c62a1))
* **docker:** refactor les variables de projet et améliorer la vérification des doublons dans les déclarations Docker ([6343bdc](https://github.com/vegito-app/docker/commit/6343bdc53b871d4650d0f56044bd383dce2597df))
* **docker:** réorganiser les variables d'environnement et améliorer la configuration du SDK Cloud et de Docker ([7dbea9b](https://github.com/vegito-app/docker/commit/7dbea9bb8942fe5e352d5332d81d62effe7e087a))

### [0.0.55](https://github.com/vegito-app/docker/compare/v0.0.54...v0.0.55) (2026-12-14)


### Features

* **docker:** améliorer la gestion des erreurs et ajouter des variables pour le projet obs-vscode-desktop-x-golang-ai-dockerd ([7f0ac97](https://github.com/vegito-app/docker/commit/7f0ac97087a1bb606edd0407c56abdde21838d17))

### [0.0.54](https://github.com/vegito-app/docker/compare/v0.0.53...v0.0.54) (2026-12-14)


### Features

* **docker:** ajouter un script gcloud-with-adc et un alias dans le script d'installation ([5a4d733](https://github.com/vegito-app/docker/commit/5a4d73343a15467113e916c758ef12f3cc217c44))

### [0.0.53](https://github.com/vegito-app/docker/compare/v0.0.52...v0.0.53) (2026-12-14)


### Features

* **docker:** ajouter des scripts de gestion des identifiants et des rôles pour Vault ([7362b4d](https://github.com/vegito-app/docker/commit/7362b4dc2cf5e948569cead2bc60d13d033dfdbd))
* **docker:** ajouter des scripts pour inspecter et gérer les conteneurs Docker ([883bf55](https://github.com/vegito-app/docker/commit/883bf554350321af03d571af3c35dfd5e2632c32))
* **docker:** ajouter un groupe cible pour le projet Vault avec Golang ([ab4b8ea](https://github.com/vegito-app/docker/commit/ab4b8ea5a083c903ee64812725db75b34d979811))

### [0.0.52](https://github.com/vegito-app/docker/compare/v0.0.51...v0.0.52) (2026-12-13)


### Features

* **docker:** ajouter des cibles de construction pour Vault. ([201c0b5](https://github.com/vegito-app/docker/commit/201c0b54b0c2c6a043e157521ab37358bc522865))
* **docker:** ajouter des scripts d'installation et de configuration pour Vault ([8235297](https://github.com/vegito-app/docker/commit/823529731accd7719a1c2a7c90fa19a6f9b0c145))

### [0.0.51](https://github.com/vegito-app/docker/compare/v0.0.50...v0.0.51) (2026-12-13)


### Features

* **docker:** provide reusable Docker and Buildx CLI helpers ([682d7e3](https://github.com/vegito-app/docker/commit/682d7e306bdc39910ce8a55439956ea9d43caef5))

### [0.0.50](https://github.com/vegito-app/docker/compare/v0.0.49...v0.0.50) (2026-12-13)


### Features

* **ci:** ajouter de nouveaux groupes pour les projets Trixie ([0464961](https://github.com/vegito-app/docker/commit/0464961f3854c777a4a2a0e1926fc88f2b874227))


### Bug Fixes

* **trixie:** corriger la cible de l'image Debian dans le contexte CI ([bcab297](https://github.com/vegito-app/docker/commit/bcab29759e03965b77695cba4feab96266556dc6))

### [0.0.49](https://github.com/vegito-app/docker/compare/v0.0.48...v0.0.49) (2026-12-13)


### Features

* **gcloud:** ajouter des alias et une fonction pour afficher l'état de gcloud ([3f5816a](https://github.com/vegito-app/docker/commit/3f5816a7d6c3988b6605d86468cbdef39b88b5d4))
* **gcloud:** ajouter un script pour révoquer les tokens OAuth ([6532390](https://github.com/vegito-app/docker/commit/6532390080330d8f422bba2247d1dce1fe413b32))


### Bug Fixes

* **gcloud:** enforce persistent credential permissions ([c50c4b0](https://github.com/vegito-app/docker/commit/c50c4b0095f0bbd6f8812e5c9d88d8c8c6fc311a))

### [0.0.48](https://github.com/vegito-app/docker/compare/v0.0.47...v0.0.48) (2026-12-12)


### Features

* **docker:** ajouter un script pour configurer les identifiants d'application Google ([09bc0e5](https://github.com/vegito-app/docker/commit/09bc0e53da9304355fbe4a7699c299a57c9a617f))


### Bug Fixes

* **bash:** corriger la syntaxe de trap dans plusieurs scripts d'installation ([6f0611f](https://github.com/vegito-app/docker/commit/6f0611f5f7f271672d97681c8fa0a3850d51cfd8))

### [0.0.47](https://github.com/vegito-app/docker/compare/v0.0.46...v0.0.47) (2026-12-12)


### Features

* **docker:** ajouter des fonctions pour gérer l'authentification ADC et la publication des identifiants de service ([2ab5dc6](https://github.com/vegito-app/docker/commit/2ab5dc6824e59e6d5c005d2861b7e7c81d8c4133))


### Bug Fixes

* **docker:** corriger le chemin de configuration de gcloud dans le script d'installation ([2fe8248](https://github.com/vegito-app/docker/commit/2fe82484da917b132bcf229d5e6421775227a55b))

### [0.0.46](https://github.com/vegito-app/docker/compare/v0.0.45...v0.0.46) (2026-12-12)


### Features

* **docker:** ajouter des fonctions pour gérer l'authentification ADC et l'impersonation de service ([403fcd3](https://github.com/vegito-app/docker/commit/403fcd31885639be662bd5d9947087a3850b9ff3))

### [0.0.45](https://github.com/vegito-app/docker/compare/v0.0.44...v0.0.45) (2026-12-11)


### Bug Fixes

* **docker:** ajouter la variable d'environnement GCLOUD dans le Dockerfile ([db8c799](https://github.com/vegito-app/docker/commit/db8c799f22ae3d434b59ec10fa2566947c8cff0c))
* **docker:** mettre à jour la version de Go à 1.27.5 dans docker-bake.hcl ([59f3714](https://github.com/vegito-app/docker/commit/59f37142cfe332db639707ab926e1db4c12a63f4))

### [0.0.44](https://github.com/vegito-app/docker/compare/v0.0.43...v0.0.44) (2026-12-10)


### Bug Fixes

* **docker:** corriger les cibles des groupes dans docker-bake.hcl ([c6a94f6](https://github.com/vegito-app/docker/commit/c6a94f682d027c1841171ae2a77a90621112fbb6))

### [0.0.43](https://github.com/vegito-app/docker/compare/v0.0.42...v0.0.43) (2026-12-10)


### Bug Fixes

* **docker:** renommer les variables d'environnement USER en NON_ROOT_USER dans les Dockerfiles ([d298b69](https://github.com/vegito-app/docker/commit/d298b6907a8f6b159a6fd4cc1e03495636f4d51e))

### [0.0.42](https://github.com/vegito-app/docker/compare/v0.0.41...v0.0.42) (2026-12-10)


### Bug Fixes

* **docker:** corriger la configuration buildkitd pour l'architecture ARM ([dce9279](https://github.com/vegito-app/docker/commit/dce9279057f806e8a7d99c842467956b34c260c7))

### [0.0.41](https://github.com/vegito-app/docker/compare/v0.0.40...v0.0.41) (2026-12-09)


### Features

* **dockerd:** normaliser la notation DNS des hôtes Docker dans la fonction get_upstream_dns ([6eca5ef](https://github.com/vegito-app/docker/commit/6eca5ef8700c7ba336a45da4b07dfd54dd433414))

### [0.0.40](https://github.com/vegito-app/docker/compare/v0.0.39...v0.0.40) (2026-12-09)


### Features

* **vault:** ajouter une fonction pour mettre à jour les identifiants SecretID d'AppRole ([cfcd84a](https://github.com/vegito-app/docker/commit/cfcd84acb617e80817457560ba0ede488d8dfc93))

### [0.0.39](https://github.com/vegito-app/docker/compare/v0.0.38...v0.0.39) (2026-12-09)


### Features

* **docker:** ajouter un groupe cible pour le projet docker-ssh-bridge ([df39f8a](https://github.com/vegito-app/docker/commit/df39f8a263191c026644204c79dcf2f06019ad25))

### [0.0.38](https://github.com/vegito-app/docker/compare/v0.0.37...v0.0.38) (2026-12-08)


### Features

* **docker:** ajouter une cible de build pour le projet golang-ai-dockerd ([3398ddd](https://github.com/vegito-app/docker/commit/3398ddd9bc4968d06119d679f74ef9e0972230b4))
* **docker:** supprimer les variables et cibles liées au projet golang-ai-dockerd ([9b0a548](https://github.com/vegito-app/docker/commit/9b0a54824111d424f9ea7c946ce60b15032cb456))

### [0.0.37](https://github.com/vegito-app/docker/compare/v0.0.36...v0.0.37) (2026-12-07)


### Features

* **docker:** ajouter des scripts d'installation pour Google Cloud et Vault ([b3dc191](https://github.com/vegito-app/docker/commit/b3dc1913f8e976a3c6bfc00dcbcc0d18cd558ccc))
* **docker:** ajouter le guide de l'agent DockerSphere ([f0c3446](https://github.com/vegito-app/docker/commit/f0c344607c9c54c7f51489f5a8512b58395dd9b2))

### [0.0.36](https://github.com/vegito-app/docker/compare/v0.0.35...v0.0.36) (2026-12-07)


### Features

* **docker:** ajouter des scripts d'installation pour Google Cloud et Vault ([b1374af](https://github.com/vegito-app/docker/commit/b1374afea1640fd83d3485d36ffecc64779035e2))

### [0.0.35](https://github.com/vegito-app/docker/compare/v0.0.34...v0.0.35) (2026-12-07)


### Features

* **vault:** ajouter des fonctions pour l'authentification et la gestion des secrets Vault ([f256d28](https://github.com/vegito-app/docker/commit/f256d28e244e0bf54e4cc4f64deb5d91deb8ae9b))

### [0.0.34](https://github.com/vegito-app/docker/compare/v0.0.33...v0.0.34) (2026-12-07)


### Features

* **gcloud:** ajouter une fonction pour la gestion des comptes Google Cloud dans .bashrc.d ([c0019e1](https://github.com/vegito-app/docker/commit/c0019e157679bba87fe0a95235dae2e094de851b))


### Bug Fixes

* **docker:** renommer le fichier de configuration bash pour le projet ([917cad1](https://github.com/vegito-app/docker/commit/917cad1d51ca77090c5fe38840271dfeb9f41f40))

### [0.0.33](https://github.com/vegito-app/docker/compare/v0.0.32...v0.0.33) (2026-12-07)


### Bug Fixes

* **docker:** ajouter le dépôt APT de HashiCorp et installer Vault CLI ([f0e581e](https://github.com/vegito-app/docker/commit/f0e581e0dce4ce5d5c92e9a3c0070788e1d522ec))
* **docker:** ajouter une variable d'environnement pour le fichier de log de Chrome ([760431f](https://github.com/vegito-app/docker/commit/760431f6945a73cd32d2170b9da3232873d58f25))

### [0.0.32](https://github.com/vegito-app/docker/compare/v0.0.31...v0.0.32) (2026-12-02)


### Bug Fixes

* **docker:** ajouter des paquets supplémentaires pour les dépendances et nettoyer le Dockerfile ([b5e2ab6](https://github.com/vegito-app/docker/commit/b5e2ab62cd6746d02bcaf0d8c27c62761b6cb609))
* **docker:** améliorer le script d'installation du pilote NVIDIA avec des vérifications et une configuration de dépôt ([72a2934](https://github.com/vegito-app/docker/commit/72a293417b1fe4669ec38ec128b597e99e0b8163))

### [0.0.31](https://github.com/vegito-app/docker/compare/v0.0.30...v0.0.31) (2026-12-02)


### Bug Fixes

* **docker:** corriger la syntaxe de la variable dans la fonction kill_jobs ([735577b](https://github.com/vegito-app/docker/commit/735577bcd92e745467cce7e3c8729d32b17518a6))

### [0.0.30](https://github.com/vegito-app/docker/compare/v0.0.29...v0.0.30) (2026-11-29)


### Bug Fixes

* **docker:** corriger l'affichage du mode d'affichage dans le script de démarrage ([0cf64be](https://github.com/vegito-app/docker/commit/0cf64bee3c30f78526f0988325aec6bde138c948))

### [0.0.29](https://github.com/vegito-app/docker/compare/v0.0.28...v0.0.29) (2026-11-28)


### Bug Fixes

* **docker:** ajouter des variables d'environnement pour le mode d'affichage et les capacités du pilote NVIDIA ([942eb06](https://github.com/vegito-app/docker/commit/942eb0681b03128eae318a660d3e43b6073f58cc))

### [0.0.28](https://github.com/vegito-app/docker/compare/v0.0.27...v0.0.28) (2026-11-28)


### Bug Fixes

* **docker:** mettre à jour le mode d'affichage par défaut et améliorer la détection automatique du GPU ([b725531](https://github.com/vegito-app/docker/commit/b725531c38c07b57979335cdd093ea09cbb9c8e3))

### [0.0.27](https://github.com/vegito-app/docker/compare/v0.0.26...v0.0.27) (2026-11-26)


### Bug Fixes

* **docker:** ajouter la variable d'environnement VEGITO_DOCKER_BUILDX_ARM_BUILDER_ENDPOINT dans la configuration Docker ([1af5768](https://github.com/vegito-app/docker/commit/1af57686593ae8f3be962b6a879c2dce0688c428))
* **docker:** renommer les variables de mode GPU en mode d'affichage dans Dockerfile et script de démarrage ([7032481](https://github.com/vegito-app/docker/commit/7032481a1c60053848ad9f2fa8634190b91885d9))

### [0.0.26](https://github.com/vegito-app/docker/compare/v0.0.25...v0.0.26) (2026-11-23)


### Features

* **tmux:** ajouter la persistance de la configuration TMUX et l'historique Bash ([9bf1d0d](https://github.com/vegito-app/docker/commit/9bf1d0df41e9d5d9b4304320eca2a5bb6eb84d49))

### [0.0.25](https://github.com/vegito-app/docker/compare/v0.0.24...v0.0.25) (2026-11-22)


### Bug Fixes

* **docker:** mettre à jour les cibles de contexte pour les versions Debian dans docker-bake.hcl ([dd26d1d](https://github.com/vegito-app/docker/commit/dd26d1da22ad60cda097d2111e0d7dc216f0b076))

### [0.0.24](https://github.com/vegito-app/docker/compare/v0.0.23...v0.0.24) (2026-11-22)


### Bug Fixes

* **docker:** corriger la variable VEGITO_DOCKER_BUILDXARM_ENABLE_BUILDER dans le fichier docker.mk ([371658f](https://github.com/vegito-app/docker/commit/371658fc17e54e141261d06c2fd438b074b6fa20))

### [0.0.23](https://github.com/vegito-app/docker/compare/v0.0.22...v0.0.23) (2026-11-22)


### Features

* **docker:** ajouter un nouveau fichier pour la configuration de l'image Docker Terraform Golang ([d01cb1c](https://github.com/vegito-app/docker/commit/d01cb1c63d7e9d2b3bc3ddb3ade6fb1d018b90bd))

### [0.0.22](https://github.com/vegito-app/docker/compare/v0.0.21...v0.0.22) (2026-11-22)


### Bug Fixes

* **docker:** add fallback debian-entrypoint.sh execution if desktop-x ([517eb78](https://github.com/vegito-app/docker/commit/517eb78ec128907b9425872b081f0e0bcf538464))
* **docker:** corriger le nom de la cible 'debian-terraform-golang-docker' dans les cibles de construction ([73595dd](https://github.com/vegito-app/docker/commit/73595ddedd9b64e3ec696187ba585e2cdaf92add))

### [0.0.21](https://github.com/vegito-app/docker/compare/v0.0.20...v0.0.21) (2026-11-19)


### Features

* **docker:** ajouter la cible 'debian-project-golang-docker-terraform' aux cibles de construction ([8e0e5ae](https://github.com/vegito-app/docker/commit/8e0e5ae6174071d9fba31f0cb4ad2a20515e31b6))
* **docker:** ajouter une nouvelle cible 'vegito-trixie-debian-project-golang-terraform-docker-ci' au groupe 'vegito-local-ci' ([ea25a04](https://github.com/vegito-app/docker/commit/ea25a0440e73fa515ddc10afc7b94aeab77d1eee))


### Bug Fixes

* **docker:** corriger le nom de la cible 'vegito-trixie-debian-project-golang-docker-terraform-ci' dans le groupe 'vegito-local-ci' ([7bed591](https://github.com/vegito-app/docker/commit/7bed59178225372e5c62be2fcb7d89d47ef2c0b4))

### [0.0.20](https://github.com/vegito-app/docker/compare/v0.0.19...v0.0.20) (2026-11-17)


### Features

* **docker:** ajouter la cible 'vegito-trixie-debian-flutter-desktop-x' aux cibles de libération ([4536946](https://github.com/vegito-app/docker/commit/4536946afbb894a494373865947640281ad65bcb))
* **docker:** mettre à jour les cibles du groupe 'vegito-local-ci' pour inclure le suffixe '-ci' ([b946b0d](https://github.com/vegito-app/docker/commit/b946b0dbfd397866b5420078bd94ca473016c751))

### [0.0.19](https://github.com/vegito-app/docker/compare/v0.0.18...v0.0.19) (2026-11-17)


### Features

* **docker:** ajouter des cibles de libération pour l'intégration locale et organisationnelle ([b5dfd7a](https://github.com/vegito-app/docker/commit/b5dfd7ae8ce21767c069c26aa279964cb8936f5f))
* **docker:** ajouter l'installation de tous les formats binaires dans la configuration de buildx ([ee58db4](https://github.com/vegito-app/docker/commit/ee58db47eb7a23a6d882b11c706a4c9916502fef))
* **docker:** ajouter un groupe cible pour l'utilisation spécifique du projet vegito-app/local ([2fbd0dd](https://github.com/vegito-app/docker/commit/2fbd0dd384549d7f0e5aac63129e05502afb2201))

### [0.0.18](https://github.com/vegito-app/docker/compare/v0.0.17...v0.0.18) (2026-11-17)


### Features

* **docker:** ajouter des fonctions grep et find personnalisées dans le script d'installation ([e1be5ca](https://github.com/vegito-app/docker/commit/e1be5ca79f7ebfdeec3cfab2119e93851f0b075f))

### [0.0.17](https://github.com/vegito-app/docker/compare/v0.0.16...v0.0.17) (2026-11-15)


### Features

* **docker:** ajouter des alias pour grep et git grep dans le script d'installation ([3ee5987](https://github.com/vegito-app/docker/commit/3ee598795c346f7584c8bd710c8a4586aace6184))
* **docker:** ajouter des cibles et des variables pour l'image Debian Trixie ([da09ecc](https://github.com/vegito-app/docker/commit/da09ecc3b45c4459c908722a2cb392c0ed9ff36e))


### Bug Fixes

* **docker:** mettre à jour la version de Go à 1.27.4 ([e464478](https://github.com/vegito-app/docker/commit/e464478af8bd6d1b53363dbf907e049d70d0cd68))
* **docker:** renommer les groupes et cibles pour utiliser le préfixe 'vegito-dockerhub' ([fd4e587](https://github.com/vegito-app/docker/commit/fd4e587a4cd0fd40ea8481bbcd3531cb680e947f))

### [0.0.16](https://github.com/vegito-app/docker/compare/v0.0.15...v0.0.16) (2026-11-07)


### Bug Fixes

* **docker:** mettre à jour les variables d'image pour utiliser les valeurs les plus récentes ([4ef1690](https://github.com/vegito-app/docker/commit/4ef16908dadb4475d367670b2c23a1a876354798))

### [0.0.15](https://github.com/vegito-app/docker/compare/v0.0.14...v0.0.15) (2026-11-07)


### Features

* **docker:** ajouter le gestionnaire de fichiers Thunar et améliorer les messages de configuration dans les scripts d'entrée ([239cad3](https://github.com/vegito-app/docker/commit/239cad301561be88d7ddd6931f4a880a7d13ff08))

### [0.0.14](https://github.com/vegito-app/docker/compare/v0.0.13...v0.0.14) (2026-11-06)


### Features

* **docker:** ajouter la cible de construction pour le projet Docker Terraform dans vegito.mk ([ca9b720](https://github.com/vegito-app/docker/commit/ca9b7207f8d76471c30e2a2e599e85f12bf41b73))

### [0.0.13](https://github.com/vegito-app/docker/compare/v0.0.12...v0.0.13) (2026-11-02)


### Features

* **docker:** ajouter la prise en charge de la construction et de la publication d'images Docker pour le dépôt Docker Hub ([12a9d1d](https://github.com/vegito-app/docker/commit/12a9d1da13627d6295e3824164a227f38f23ac73))


### Bug Fixes

* **docker:** corriger le nom de la variable VEGITO_DOCKER_HUB_REPOSITORY et ajouter 'hub' aux cibles de publication ([35ac8e2](https://github.com/vegito-app/docker/commit/35ac8e297d9093dec4ba03a428349fa85473da9c))

### [0.0.12](https://github.com/vegito-app/docker/compare/v0.0.11...v0.0.12) (2026-10-30)


### Bug Fixes

* **docker:** renommer VEGITO_APP_INTERNAL_TARGETS en VEGITO_APP_RELEASE_TARGETS et mettre à jour les cibles de construction ([4abc27b](https://github.com/vegito-app/docker/commit/4abc27bcf8fbdc1d886b9778f10cde988e69d64d))

### [0.0.11](https://github.com/vegito-app/docker/compare/v0.0.10...v0.0.11) (2026-10-29)


### Features

* **docker:** ajouter des cibles internes pour la construction d'images et réorganiser les cibles par défaut ([f4c0f54](https://github.com/vegito-app/docker/commit/f4c0f546f7acde5493d471e11e779727e47c3bca))
* **docker:** ajouter une nouvelle variable pour la version de Gitleaks ([3a56840](https://github.com/vegito-app/docker/commit/3a568409151a1cd05cbf0473e06b4d1b790144ce))


### Bug Fixes

* **docker:** mettre à jour la version de Go à 1.27.3 ([34267e7](https://github.com/vegito-app/docker/commit/34267e7fc4fba019ec41340fc2a032be3d2ee6a6))
* **docker:** mettre à jour le registre Docker Hub à vegitoapp ([736caf5](https://github.com/vegito-app/docker/commit/736caf5934ecfe7aec8b800704aadb31ea9baf97))
* **docker:** mettre à jour les versions de Docker, Terraform, K9S et Gitleaks ([c9fca5e](https://github.com/vegito-app/docker/commit/c9fca5e82054ad8a86f38445db22d0326da7b1a6))

### [0.0.10](https://github.com/vegito-app/docker/compare/v0.0.9...v0.0.10) (2026-10-27)


### Features

* **docker:** réorganiser les cibles de construction et ajouter un fichier vegito.mk pour l'intégration interne ([0d0594d](https://github.com/vegito-app/docker/commit/0d0594d37b07236b98cc7ad0558e85cba5983ed5))

### [0.0.9](https://github.com/vegito-app/docker/compare/v0.0.8...v0.0.9) (2026-10-27)


### Features

* **docker:** réorganiser les cibles de construction et ajouter un fichier vegito.mk pour l'intégration interne ([74f0078](https://github.com/vegito-app/docker/commit/74f0078a1c4935089aaf1746d27b12b6d93e3d77))

### [0.0.8](https://github.com/vegito-app/docker/compare/v0.0.7...v0.0.8) (2026-10-26)


### Features

* **docker:** ajouter des variables pour les registres Docker et le dépôt public ([d27af9d](https://github.com/vegito-app/docker/commit/d27af9d21382df90e46500ad73493d1400c1467e))
* **docker:** ajouter plusieurs groupes de construction pour vegito-app dans Makefile et docker-bake.hcl ([924ac65](https://github.com/vegito-app/docker/commit/924ac657785f6ba429dacc64aba232937a0360fd))
* **docker:** ajouter un fichier de configuration buildkitd et des options de pilote pour Docker Buildx ([eb5d492](https://github.com/vegito-app/docker/commit/eb5d492c812461fe5e61a4d045177880f82eb75e))

### [0.0.7](https://github.com/vegito-app/docker/compare/v0.0.6...v0.0.7) (2026-10-25)


### Features

* **docker:** ajouter des variables pour le dépôt Docker privé et mettre à jour les références d'images ([056e52b](https://github.com/vegito-app/docker/commit/056e52babecd41494ee0677ace7265b8a2d92b5a))

### [0.0.6](https://github.com/vegito-app/docker/compare/v0.0.5...v0.0.6) (2026-10-24)


### Features

* **docker.mk:** déplacer la gestion des cibles de construction avec buildx et mise à jour des répertoires Docker ([837c8c2](https://github.com/vegito-app/docker/commit/837c8c234a71db0e58090aad8dfc88abb4b1e72d))
* **docker.mk:** réorganiser les inclusions et ajouter la configuration DNS pour BuildKit ([a2ea939](https://github.com/vegito-app/docker/commit/a2ea9396c937281957e31b0cf65f4e55acf440f9))
* **lab.mk:** ajouter un fichier pour la gestion des connexions aux registres Docker du laboratoire Vegito ([e7a2442](https://github.com/vegito-app/docker/commit/e7a244266857802288c74837a295da33f57f17fd))
* **lab.mk:** ajouter un fichier pour la gestion des connexions aux registres Docker du laboratoire Vegito ([487f344](https://github.com/vegito-app/docker/commit/487f3447d5096d38617d7c93956b3a2d3ea2d484))


### Bug Fixes

* **.gitignore:** ajouter des règles pour ignorer les fichiers de log ([65eb59d](https://github.com/vegito-app/docker/commit/65eb59dbc7ba3086629a75b711efb2b610c1d705))
* **build-foundation-images:** rendre les identifiants de projet Google Cloud obligatoires ([f5a6c34](https://github.com/vegito-app/docker/commit/f5a6c3454da76383187e8f128c7b1219675da646))
* **build-foundation-images:** supprimer la commande de connexion Docker dans le workflow ([bbc9157](https://github.com/vegito-app/docker/commit/bbc9157b28283bc5b2997f57ba74fa88dfeb8328))
* **Makefile, docker.mk:** mettre à jour les registres Docker pour utiliser 'lab' par défaut ([9b8a71a](https://github.com/vegito-app/docker/commit/9b8a71a32e0cd305f48cbaaddeeda6d2e1ab450e))
* **Makefile:** mettre à jour les dépôts Docker publics et privés pour le projet Vegito ([e19cda2](https://github.com/vegito-app/docker/commit/e19cda2e236922a82697a6991babee29ef23d9d0))

### [0.0.5](https://github.com/vegito-app/docker/compare/v0.0.4...v0.0.5) (2026-10-23)


### Features

* **docker:** ajouter un script d'attente pour la disponibilité de l'affichage X ([a3e8843](https://github.com/vegito-app/docker/commit/a3e8843d21968d7187bb22e92dfbe7e9891624aa))


### Bug Fixes

* **build-foundation-images.yml:** ajouter la variable VEGITO_DOCKER_BUILDX_ENABLE_ARM_BUILDER pour activer le support ARM ([3a455d4](https://github.com/vegito-app/docker/commit/3a455d433d00dba8337e571451719b87b78a2a07))
* **container-dind-start.sh:** améliorer la gestion des processus en arrière-plan et ajouter des vérifications de démarrage du daemon Docker ([c49f71c](https://github.com/vegito-app/docker/commit/c49f71c7bef262327b978f7128d01ec95e085847))
* **docker-bake.hcl:** ajouter le groupe vegito-app-ci aux cibles de construction ([baf64d4](https://github.com/vegito-app/docker/commit/baf64d4512784be26ae3dea18aea78e6fa2d2726))
* **docker-bake.hcl:** mettre à jour les cibles de contexte pour les cibles de Debian Bookworm ([b357b56](https://github.com/vegito-app/docker/commit/b357b564e60771afa7962a60b7384040e5044af4))
* **docker-bake.hcl:** renommer le groupe de CI pour le robotframework en vegito-trixie-debian-robotframework-ci ([292bb6c](https://github.com/vegito-app/docker/commit/292bb6c8a50f5dfcc5da3e9dbbc437268ae4d1ef))
* **docker-bake.hcl:** supprimer le groupe docker-rust-alpine-ci des cibles de construction ([a0b7805](https://github.com/vegito-app/docker/commit/a0b7805170fa6fae4667a8e4d62ec7e907e07990))
* **docker-bake.hcl:** supprimer le groupe par défaut et ajuster le groupe release-ci ([4137987](https://github.com/vegito-app/docker/commit/4137987a93d8b6c6ddad602e85144b8082472fd2))
* **docker.mk:** ajuster la configuration de buildx pour prendre en charge les architectures ARM et AMD64 ([f62e3a5](https://github.com/vegito-app/docker/commit/f62e3a5b911f6854ad76ca1924b0d9dbdb98ae3c))
* **docker.mk:** corriger la syntaxe des commandes docker buildx pour une meilleure lisibilité et cohérence ([dd33a93](https://github.com/vegito-app/docker/commit/dd33a9338d0aa6cb7d23add3ee893f0d7e07b323))
* **docker.mk:** mettre à jour l'endpoint du constructeur ARM pour utiliser un nom d'hôte ([a299596](https://github.com/vegito-app/docker/commit/a299596fbd81184c7a0241869d28a587de660451))
* **Dockerfiles:** mettre à jour le chemin HOME pour les utilisateurs non root dans les Dockerfiles Debian ([b84f317](https://github.com/vegito-app/docker/commit/b84f31706848eb4b6e11b2bfe39a6344d2313108))
* **trixie.docker-bake.hcl:** ajouter la prise en charge des plateformes pour les cibles de version et de dernière image ([32d54ae](https://github.com/vegito-app/docker/commit/32d54aece9179fb0528572fada01ce471ecba086))
* **trixie.docker-bake.hcl:** corriger les chemins d'image pour utiliser la base d'images correcte ([ca55a70](https://github.com/vegito-app/docker/commit/ca55a70a3c113815dd75e07f400ab622348f6960))
* **trixie.docker-bake.hcl:** corriger les chemins d'image pour utiliser la base d'images Debian appropriée ([63c7f9b](https://github.com/vegito-app/docker/commit/63c7f9bee35a6b94f559d332af79c8589eff6e68))
* **trixie.docker-bake.hcl:** mettre à jour le contexte de la cible pour utiliser la version la plus récente de l'image Debian ([7642abc](https://github.com/vegito-app/docker/commit/7642abcc0547d854989405625d6efe5d76dd8617))

### [0.0.5](https://github.com/vegito-app/docker/compare/v0.0.4...v0.0.5) (2026-10-19)


### Bug Fixes

* **container-dind-start.sh:** améliorer la gestion des processus en arrière-plan et ajouter des vérifications de démarrage du daemon Docker ([c49f71c](https://github.com/vegito-app/docker/commit/c49f71c7bef262327b978f7128d01ec95e085847))
* **docker.mk:** ajuster la configuration de buildx pour prendre en charge les architectures ARM et AMD64 ([f62e3a5](https://github.com/vegito-app/docker/commit/f62e3a5b911f6854ad76ca1924b0d9dbdb98ae3c))
* **docker.mk:** corriger la syntaxe des commandes docker buildx pour une meilleure lisibilité et cohérence ([dd33a93](https://github.com/vegito-app/docker/commit/dd33a9338d0aa6cb7d23add3ee893f0d7e07b323))
* **docker.mk:** mettre à jour l'endpoint du constructeur ARM pour utiliser un nom d'hôte ([a299596](https://github.com/vegito-app/docker/commit/a299596fbd81184c7a0241869d28a587de660451))
* **trixie.docker-bake.hcl:** corriger les chemins d'image pour utiliser la base d'images correcte ([ca55a70](https://github.com/vegito-app/docker/commit/ca55a70a3c113815dd75e07f400ab622348f6960))
* **trixie.docker-bake.hcl:** corriger les chemins d'image pour utiliser la base d'images Debian appropriée ([63c7f9b](https://github.com/vegito-app/docker/commit/63c7f9bee35a6b94f559d332af79c8589eff6e68))
* **trixie.docker-bake.hcl:** mettre à jour le contexte de la cible pour utiliser la version la plus récente de l'image Debian ([7642abc](https://github.com/vegito-app/docker/commit/7642abcc0547d854989405625d6efe5d76dd8617))

### [0.0.4](https://github.com/vegito-app/docker/compare/v0.0.3...v0.0.4) (2026-10-17)


### Bug Fixes

* **docker-bake.hcl:** simplifier les cibles de construction en supprimant les suffixes obsolètes ([14dc7bd](https://github.com/vegito-app/docker/commit/14dc7bdb4977df87ae033e89ac87cb1499a1d64c))
* **Makefile, docker-bake.hcl, docker.mk:** renommer les cibles de construction pour une meilleure clarté et cohérence ([0879634](https://github.com/vegito-app/docker/commit/0879634cd0eba5257911521e4753ae75b5993660))

### [0.0.3](https://github.com/vegito-app/docker/compare/v0.0.2...v0.0.3) (2026-10-17)


### Bug Fixes

* **docker.mk:** supprimer les variables d'image obsolètes pour simplifier la configuration ([0d6dbc7](https://github.com/vegito-app/docker/commit/0d6dbc7c792e61d6df3a9ab1fceefa958146535c))

### [0.0.2](https://github.com/vegito-app/docker/compare/v0.0.1...v0.0.2) (2026-10-17)


### Bug Fixes

* **workflows:** corriger l'utilisation de la variable use_registry_cache dans les workflows de construction et de publication ([1a51c78](https://github.com/vegito-app/docker/commit/1a51c78607758d05288846d7b20499161bd8f011))
* **workflows:** mettre à jour les groupes d'images pour le workflow vegito-app et supprimer les cibles obsolètes ([5c1fa21](https://github.com/vegito-app/docker/commit/5c1fa21e6cfcc44c9983a30d1961d9cb5d51b957))

### [0.0.1](https://github.com/vegito-app/docker/compare/v0.0.0...v0.0.1) (2026-10-17)


### Features

* Add container installation script and enhance display startup process ([c7e9455](https://github.com/vegito-app/docker/commit/c7e945530e8028abdebbdfed6b6249121936454e))
* **ai:** Add entrypoint and runtime scripts for AI container setup ([4389d88](https://github.com/vegito-app/docker/commit/4389d883f41b3832ccd9da39f1f8185b51348990))
* **ai:** integrate Hermes-Agent and update caching strategies ([9ee3a52](https://github.com/vegito-app/docker/commit/9ee3a52b210efe87c5fef544de93d06853651455))
* **build:** add Makefile for Docker image management and update docker.mk for local directory configuration ([2f0b54f](https://github.com/vegito-app/docker/commit/2f0b54f46eea4dd02e39f5ca41f1a09aea05ebcc))
* **ci:** add version finalize job to Docker release workflow ([3834069](https://github.com/vegito-app/docker/commit/38340691c324389310f9b9ffa88b20bb3d87606a))
* **container-setup:** integrate container initialization scripts and symlink bash history ([ab027ff](https://github.com/vegito-app/docker/commit/ab027ff5fdcc3b15e4e4500fe9568f17d63af4ec))
* **container:** add port forwarding for firebase-emulator 9599 ([774d94e](https://github.com/vegito-app/docker/commit/774d94ed58def5550be45b04c4b5edd263ae820e))
* **container:** refactor port forwarding for Firebase emulators to use functions ([33d5d7d](https://github.com/vegito-app/docker/commit/33d5d7d97571efe4316bad7d7b87ef259421ad95))
* **debian-terraform-dockerd:** set a new pack for terraform projects using dockerd runtime ([406df3a](https://github.com/vegito-app/docker/commit/406df3a623ec39fc93ff3b4a6094e52703b83b13))
* **debian/obs:** add modular entrypoint and startup scripts ([352d180](https://github.com/vegito-app/docker/commit/352d180dcae042d3fcccef348df43a717ff91d0f))
* **debian:** add container entrypoint and install scripts ([4b4fa17](https://github.com/vegito-app/docker/commit/4b4fa176250dd2a65297d81e79f1ec3a27d39c4d))
* **debian:** Add Docker bake configurations and Dockerfiles for Debian Trixie and local project builders ([4016db0](https://github.com/vegito-app/docker/commit/4016db0b1c0347688a99059af1937679a4c4e164))
* **debian:** Add Dockerfiles and configuration for Kubernetes, Node.js, and Terraform ([3f4e88b](https://github.com/vegito-app/docker/commit/3f4e88b711bde6f6f90ca2e7bce287a5faf4cedc))
* **debian:** add vscode golang ai docker targets and variables ([405c319](https://github.com/vegito-app/docker/commit/405c3196b4d03e3223f23aed5adba21b07f65fcd))
* **debian:** enhance container setup with persistent configurations ([273827d](https://github.com/vegito-app/docker/commit/273827d141628d58e39f47bca3831640e04f9a7d))
* **debian:** improve bashrc usability and refactor docker image variables ([5d87ce8](https://github.com/vegito-app/docker/commit/5d87ce8e2cec80fccf66669b2b24eadd55141122))
* **debian:** Update Dockerfile for Debian and add new scripts for container setup ([6ff9bd2](https://github.com/vegito-app/docker/commit/6ff9bd2ac98426111803cad5e864e083b9094950))
* **debian:** update Dockerfile for versioning and improve cache handling ([65a54b1](https://github.com/vegito-app/docker/commit/65a54b16e1597363c84936266f93d7b70c9cb705))
* **desktop-x:** add Docker setup for GPU-accelerated Linux desktop environment ([c5e5293](https://github.com/vegito-app/docker/commit/c5e5293c1fe9de5cec4d92959054e1092c723f6f))
* **desktop-x:** add startup script for x11vnc and xpra ([aadcf66](https://github.com/vegito-app/docker/commit/aadcf66b37ac60b207afa19bbaa627a228b8036e))
* **display:** refactor display startup scripts for improved structure and clarity ([0863277](https://github.com/vegito-app/docker/commit/0863277677d9d1d557d1d602167f729826ba1a54))
* **docker-bake:** add local target groups across multiple HCL files ([5853bc5](https://github.com/vegito-app/docker/commit/5853bc524f68e6e933ebda4e65e101ca8b384aa0))
* **docker:** add bundle specifics and expand image definitions ([c434155](https://github.com/vegito-app/docker/commit/c4341555a7401c966b39bb90140cd3bf7af2c2be))
* **docker:** add debian-golang context to docker-bake setup ([10d5e5f](https://github.com/vegito-app/docker/commit/10d5e5f173b4f3e224daa6cbb867f6fa11efd41d))
* **docker:** add Docker Bake configurations for debian and trixie projects ([112c577](https://github.com/vegito-app/docker/commit/112c57755f2236f5f6b239c0bf9d8830915d26fc))
* **docker:** add Dockerfile and docker-bake configuration for Alpine images ([80d91cb](https://github.com/vegito-app/docker/commit/80d91cb50ac977d0ac5f6224941fb88af499376b))
* **docker:** add Dockerfile and docker-bake.hcl for Debian image setup and caching ([e57bcfc](https://github.com/vegito-app/docker/commit/e57bcfcf456864b4a8e323b46c77827339b7770e))
* **docker:** add Dockerfile and docker-bake.hcl for Flutter on Debian ([c9ed7f5](https://github.com/vegito-app/docker/commit/c9ed7f547bd544be81d52dc23f534864c2445eb5))
* **docker:** add Dockerfiles and docker-bake configurations for Alpine and Debian images ([ef9f68f](https://github.com/vegito-app/docker/commit/ef9f68f500c3c5ac3cdcb173bc99a6d2fdadaa38))
* **docker:** add Dockerfiles and HCL files for dind-rootless, golang, and rust images ([69b392a](https://github.com/vegito-app/docker/commit/69b392a5d2e00fc27d53771f81490eb89059da28))
* **docker:** add Dockerfiles for dind-rootless, golang, and rust images ([0e96949](https://github.com/vegito-app/docker/commit/0e969493e3d5722962f681464729208661752a38))
* **docker:** Add Dockerfiles, scripts, and configurations for Debian and Trixie images ([fb42aea](https://github.com/vegito-app/docker/commit/fb42aea58e1d0159c6cbff2f5677de5e1df77062))
* **docker:** add entrypoint and install scripts to debian golang Dockerfile ([6fdafe4](https://github.com/vegito-app/docker/commit/6fdafe46c3561c57538b389e8e4eb2b2eefbf6bc))
* **docker:** add Golang AI Docker support for Debian builds ([f77da9c](https://github.com/vegito-app/docker/commit/f77da9ca9a4927e967dfb8e1d5a0b2c86f113bc4))
* **docker:** add new CI targets for Trixie Debian Python Docker ([02fbbc1](https://github.com/vegito-app/docker/commit/02fbbc100969640798678af0b7f9b4021e726864))
* **docker:** add new Docker configuration and build setup ([491e3e3](https://github.com/vegito-app/docker/commit/491e3e37f7963485bc6973754a7d39222dc819e2))
* **docker:** add Python Docker image support and update related configurations ([f6d48f9](https://github.com/vegito-app/docker/commit/f6d48f9759732de9355bddd15252b7ae8df51d22))
* **docker:** add support for Golang project-specific Docker builds ([28bb7b2](https://github.com/vegito-app/docker/commit/28bb7b2a9e668af4664145e0b49f41e56b9cf039))
* **docker:** add support for new Golang desktop and Docker images ([2408d3b](https://github.com/vegito-app/docker/commit/2408d3b295a6a59dde745fa0a44527521aea35b1))
* **docker:** add support for OBS in Debian specifics and images ([4b72900](https://github.com/vegito-app/docker/commit/4b7290024014cf33f08d4823cb478d67d3163765))
* **docker:** add symlink to use bash as default shell ([79323f3](https://github.com/vegito-app/docker/commit/79323f36bc3aedde36d32fec299f2f5a1d20ab16))
* **docker:** add TARGETPLATFORM argument to Dockerfiles for improved build flexibility ([e8103ab](https://github.com/vegito-app/docker/commit/e8103ab9b8ccb91d77988dde608e91faba2c9621))
* **docker:** add vscode-golang-ai-dockerd targets to Trixie build ([7e7a990](https://github.com/vegito-app/docker/commit/7e7a990aac7dd6656c367046ffc9415844fe7e8d))
* **docker:** enhance container cache setup with rootless support ([a9e77ee](https://github.com/vegito-app/docker/commit/a9e77ee7092cd05eb95a1ed0fe3318baf4acb8fd))
* **docker:** enhance Docker setup for non-root user support ([bd3c8d2](https://github.com/vegito-app/docker/commit/bd3c8d239d7cc638b5946ef934b73480a36c3ce6))
* **docker:** introduce project-specific Docker configuration ([c4cd677](https://github.com/vegito-app/docker/commit/c4cd677a13793f3a020df751dd96f263157704e7))
* **docker:** Refactor Makefile and docker-bake.hcl for improved image management and registry configurations ([3801d3b](https://github.com/vegito-app/docker/commit/3801d3be2165cf5a4bb5367cdff59fb3229f3a4a))
* **docker:** refactor Makefile and scripts for consistent Docker image handling ([f341003](https://github.com/vegito-app/docker/commit/f341003ecf72bda2a9acbbf9e21178e57fafbe86))
* **docker:** refine DNS handling in DinD startup script ([551c612](https://github.com/vegito-app/docker/commit/551c61281ff02308ffb46f9fc8af83c890e361b2))
* **docker:** remove Terraform installation and add new Docker targets ([ec08dfc](https://github.com/vegito-app/docker/commit/ec08dfc0820770b3a7a2da0f4a464390c45a816f))
* **docker:** update Dockerfile and entrypoint.sh for improved audio support and GPU mode detection ([1288d7e](https://github.com/vegito-app/docker/commit/1288d7e672f43dc6fc0ca1e53ac5a34b7e58a07d))
* **docker:** update Dockerfile and scripts for improved user management and GPU handling ([44ff8fe](https://github.com/vegito-app/docker/commit/44ff8fe1ddee550ae2495b8bf35b8cb223687004))
* **docker:** update Dockerfiles and docker-bake configurations for Alpine and Debian images ([85f34a2](https://github.com/vegito-app/docker/commit/85f34a29dff361b6cb99026541a5da01b78d83d9))
* **docker:** update Dockerfiles and docker-bake configurations for Rust and Python images ([fdaffec](https://github.com/vegito-app/docker/commit/fdaffecb6e612103c69a48372910b325c19da7db))
* **docs:** enrich README with detailed repository information and goals ([590bdfb](https://github.com/vegito-app/docker/commit/590bdfb338e7be7c39d51d960c7ca84e7a6dd380))
* **gpu-setup:** add scripts for NVIDIA GPU support on Debian ([2ef6b01](https://github.com/vegito-app/docker/commit/2ef6b01e04515adb6d9685456afc3346fefed2ad))
* **makefile:** add vscode specifics to docker build process ([19d0660](https://github.com/vegito-app/docker/commit/19d0660af31858a4dfbd0c56b2224f0b4d841956))
* **release-ci:** ajouter de nouvelles cibles pour les images Debian et autres langages ([eed9b35](https://github.com/vegito-app/docker/commit/eed9b35c59c51eed0202c4dc8b2494cd17d6249a))
* **robotframework:** add Docker setup for Robot Framework ([8ce214e](https://github.com/vegito-app/docker/commit/8ce214eb861b773733ba928baa338e421a689804))
* **terraform:** update docker-bake targets with debian and terraform versions ([f49eef0](https://github.com/vegito-app/docker/commit/f49eef0e874bc4cea9972eb2e213cbd3dc1ef3ff))
* **vscode:** update Docker setup and add docker-bake.hcl files for image builds ([feba1b5](https://github.com/vegito-app/docker/commit/feba1b56f76192848141f97bd33e65c5d1fdbd64))
* **workflows:** add reusable version changelog and build images workflows ([028b886](https://github.com/vegito-app/docker/commit/028b886ad9efe5c5b27cad733c40d7a68b450d91))
* **xdisplay:** improve Xpra socket initialization and logging ([24409ac](https://github.com/vegito-app/docker/commit/24409acd79aceb99aa35e509e1f282e9f07b8e41))
* **xdisplay:** set default XKB layout to improve keyboard detection ([9d99d7d](https://github.com/vegito-app/docker/commit/9d99d7d06751072f55befa5cbd39f29b780022bf))


### Bug Fixes

* **build:** update Debian target contexts from desktop-x to docker ([6fbcba4](https://github.com/vegito-app/docker/commit/6fbcba41f608db3f7e8bf187fe923cd1df437a4b))
* **debian:** correct script names for installation and entrypoint ([ddcad33](https://github.com/vegito-app/docker/commit/ddcad3347ae6483695c8c81de571504c4ef24bf8))
* **docker-bake:** rename VEGITO_PUBLIC_REPOSITORY to VEGITO_PRIVATE_REPOSITORY ([a686c96](https://github.com/vegito-app/docker/commit/a686c96fd50043921c4442bbefbf4c41951f8417))
* **docker:** add tini as init system in Docker entrypoint ([eeeafd7](https://github.com/vegito-app/docker/commit/eeeafd7a46db120624527c75136b060ae430a146))
* **docker:** align target names in trixie.docker-bake.hcl ([5a3f5ae](https://github.com/vegito-app/docker/commit/5a3f5ae6731d6795d3718b6dd3a76d5fabec9d8f))
* **docker:** clean stale runtime state for Desktop-X and Xwayland ([e89cf4a](https://github.com/vegito-app/docker/commit/e89cf4a744cc482939d8fd8f50cd455ad98081de))
* **docker:** correct syntax error in container-display-start.sh echo statement ([4e9b397](https://github.com/vegito-app/docker/commit/4e9b397700abfa117d236f12f78ae3b2b2e4b0e2))
* **docker:** correct target reference for vegito-trixie-debian-project-golang-docker-latest-ci ([d6fe43e](https://github.com/vegito-app/docker/commit/d6fe43e282f2533aa99b54a836bad8257d2bb95b))
* **docker:** install aiohttp in the Dockerfile after pip install ([0c541ee](https://github.com/vegito-app/docker/commit/0c541ee07360527cf431aa283e05705c9ce1cf02))
* **docker:** mettre à jour la version de Go à 1.27.2 ([916196d](https://github.com/vegito-app/docker/commit/916196dd9c1eb35a2314eef00248635de07b847a))
* **docker:** remove debug backend access via socat in container-start.sh ([2525d43](https://github.com/vegito-app/docker/commit/2525d43011947e2dd862f2125c85eb8f8b9c8b1c))
* **docker:** remove HEALTHCHECK from Dockerfile ([edce4b6](https://github.com/vegito-app/docker/commit/edce4b6ea6d6bdc20dbebe20e26ec5677c57cae2))
* **docker:** reorganiser les groupes de cibles dans trixie.docker-bake.hcl ([79a8be6](https://github.com/vegito-app/docker/commit/79a8be6ca177424a7342d0b3ae436e08d368938e))
* **docker:** replace google-cloud-sdk with google-cloud-cli in Dockerfile ([ab2c6b9](https://github.com/vegito-app/docker/commit/ab2c6b9e2071a048547942591bdacd1d6c8692d5))
* **docker:** update Dockerfile to create a symlink for bash as sh ([173f7b2](https://github.com/vegito-app/docker/commit/173f7b29b8c700db752f1f7265477ffe1c3ed87c))
* **docker:** update Go version to 1.26.5 and remove deprecated Debian image ([62de5b5](https://github.com/vegito-app/docker/commit/62de5b56df9cc210082ca1e461c222bc7bebba7b))
* **docker:** update image path and builder endpoint configuration ([ff95d64](https://github.com/vegito-app/docker/commit/ff95d649747ce37ebe0a599ac50de360ef590d66))
* **docker:** update Node version to 22.22.0 in docker-bake.hcl ([21123f6](https://github.com/vegito-app/docker/commit/21123f647406d7f18ca4686f26cc832f1c56240e))
* **docker:** update target references for golang-docker CI configurations ([76e4e22](https://github.com/vegito-app/docker/commit/76e4e22532afc78ed790f19a95277000e69fda68))
* **golang:** remove redundant proxy installation in Dockerfile ([7f1a061](https://github.com/vegito-app/docker/commit/7f1a06107038e71d40dfb18429aaa0aa0196d416))
* **k9s:** set HOME to root before running k9s version ([8a84fb9](https://github.com/vegito-app/docker/commit/8a84fb9104e1b28633f024ce7cde446391b77c78))
* **makefile:** rename 'vegito-docker-login' to 'docker-login' ([49ea165](https://github.com/vegito-app/docker/commit/49ea165d0ec2ade7bcae5afe16de29027b16df18))
* **workflows:** corriger la variable d'utilisation du cache du registre dans le workflow de construction ([32f3bea](https://github.com/vegito-app/docker/commit/32f3bea2290128d79649d640e9d009db4fab71ac))
* **workflows:** mettre à jour la version du workflow de changelog et corriger les groupes d'images Docker ([7dfab40](https://github.com/vegito-app/docker/commit/7dfab40a8ede9b0be5f861e1b9684050d0fc6bee))
* **workflows:** mettre à jour les cibles de construction et de gestion des groupes d'images dans les fichiers Makefile et docker.mk ([391fc1b](https://github.com/vegito-app/docker/commit/391fc1b01f5383f84356c1ac1ac6b346ceab37bd))
* **workflows:** remplacer la commande d'authentification Docker par vegito-docker-login ([93a3462](https://github.com/vegito-app/docker/commit/93a34629e30a8f2aaa2b44366734d24b3ae2b77a))
* **workflows:** simplifier la gestion des secrets dans le workflow de publication Docker ([7964ac2](https://github.com/vegito-app/docker/commit/7964ac25c34fd1031ede3cf5ae640d2a1b88d618))
* **workflows:** supprimer l'environnement 'staging' des builds d'images ([42373b2](https://github.com/vegito-app/docker/commit/42373b27f09aeeba561fa6aa0c595c77b8ccd712))
* **xdisplay:** correct variable usage and improve logging ([ca1bd10](https://github.com/vegito-app/docker/commit/ca1bd10b9d6738bf746af2aaf3bcd10e4b8029e0))
* **xdisplay:** improve Xpra and Weston startup robustness ([81119c4](https://github.com/vegito-app/docker/commit/81119c4f7191285783a8c4f216d4f8565e9aea98))
* **xpra-start:** corriger le chemin du socket XPRA pour inclure le nom d'affichage ([c8d12e1](https://github.com/vegito-app/docker/commit/c8d12e195abd768609873dd57ce485f644fcfcb6))
* **xpra:** simplify XPRA start script by updating LD_PRELOAD condition ([da3805e](https://github.com/vegito-app/docker/commit/da3805efd615be11936eb38c654cd67124645948))
