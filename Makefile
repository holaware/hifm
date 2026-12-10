.PHONY: build unit-test
# Rootless Docker maps container UID 0 to the host user.
build:
	docker build --platform linux/amd64 --tag hifm-firmware-build --file tools/Dockerfile tools
	@set -e; \
	security_options=$$(docker info --format '{{json .SecurityOptions}}'); \
	case "$$security_options" in \
		*name=rootless*) build_user=0:0 ;; \
		*) build_user="$$(id -u):$$(id -g)" ;; \
	esac; \
	docker run --rm --platform linux/amd64 --user "$$build_user" \
		--mount "type=bind,source=$(CURDIR),target=/work" --workdir /work \
		hifm-firmware-build sh build.sh

unit-test:
	@set -e; \
	platform=$$(docker version --format '{{.Server.Os}}/{{.Server.Arch}}'); \
	docker build --platform "$$platform" --tag hifm-unit-tests --file tools/Dockerfile.unit-test tools; \
	docker run --rm --platform "$$platform" --mount "type=bind,source=$(CURDIR),target=/work,readonly" \
		--workdir /work hifm-unit-tests sh tests/run_unit_tests.sh "$${TEST-}"
