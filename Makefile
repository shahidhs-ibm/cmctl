include Makefile.org

.PHONY: docker-build
## Build the Docker image using Dockerfile.ubi9
## @category [shared] Build
docker-build:
	$(CTR) build \
		-f Dockerfile.ubi9 \
		--build-arg TARGETARCH=$(HOST_ARCH) \
		--build-arg TARGETOS=$(HOST_OS) \
		-t $(oci_cmctl_image_name):$(VERSION) \
		.

