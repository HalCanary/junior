#! /bin/sh

PROJECT_ROOT="$(cd "$(dirname "$0")/.."; pwd)"
case "$(uname -m)" in
    aarch64|arm64) TARGETARCH=arm64 ;;
    x86_64|amd64) TARGETARCH=amd64 ;;
    *) echo "Unsupported: $(uname -m)" >&2; exit 1 ;;
esac

set -e -x
IMAGE_NAME="${IMAGE_NAME:-claude-junior}"
TARGETOS="linux"
TARGETARCH="$TARGETARCH"
CONTAINER_ENGINE="${CONTAINER_ENGINE:-podman}"
PROJECT_ROOT="$PROJECT_ROOT"

"$CONTAINER_ENGINE" build \
    --platform $TARGETOS/$TARGETARCH \
    --build-arg TARGETOS=$TARGETOS \
    --build-arg TARGETARCH=$TARGETARCH \
    --target "$IMAGE_NAME" \
    --tag "$IMAGE_NAME" \
    "$PROJECT_ROOT"


