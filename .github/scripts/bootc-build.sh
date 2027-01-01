#!/usr/bin/env bash
set -euo pipefail
variant=${1:?} channel=${2:-testing}
# Build builder/packages/base locally in-job at this commit;
# never pull unpublished GHCR channel tags.
podman build -f builder/Containerfile -t fristad-builder:local .
podman build -f builder/packages/Containerfile \
  --build-arg BUILDER_IMAGE=fristad-builder:local -t fristad-packages:local .
podman build -f images/Containerfile --target final \
  --build-arg PACKAGES_IMAGE=fristad-packages:local \
  --build-arg VARIANT="$variant" --build-arg CHANNEL="$channel" \
  -t "ghcr.io/huntedraven7/$variant:$channel" .
