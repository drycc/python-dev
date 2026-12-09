VERSION ?= $(shell git describe --tags --exact-match 2>/dev/null || echo latest)
# DRYCC_REGISTRY defaults to the CI-injected DEV_REGISTRY when not set.
DRYCC_REGISTRY ?= ${DEV_REGISTRY}
IMAGE_PREFIX ?= drycc
IMAGE := ${DRYCC_REGISTRY}/${IMAGE_PREFIX}/python-dev:${VERSION}
PLATFORM ?= linux/amd64,linux/arm64

build:
	podman build --build-arg CODENAME=${CODENAME} --build-arg DEV_REGISTRY=${DEV_REGISTRY} -t ${IMAGE} rootfs

push: build
	podman push ${IMAGE}

test: build
	podman run --rm ${IMAGE} codecovcli --version
	podman run --rm ${IMAGE} flake8 /usr/local/bin/netcat