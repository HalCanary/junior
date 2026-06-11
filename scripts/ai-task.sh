#! /bin/sh

CONTAINER_ENGINE="${CONTAINER_ENGINE:-podman}"
AGENT="${AGENT:-claude}"

################################################################################

set -e -x

TASK="$1"
shift

SCRIPT_DIR="$(cd "$(dirname "$0")/.." && pwd)"
case "$AGENT" in
    claude)
        ENV_FILE="${SCRIPT_DIR}/agents/claude-code/claude.env"
        IMAGE_NAME="claude-junior"
        ;;
    *)  echo error: AGENT=\"$AGENT\" not understood >&2
        exit 1
        ;;
esac

PROMPT_FILE="${SCRIPT_DIR}/prompts/${TASK}.md"
if ! [ -f "$PROMPT_FILE" ]; then
    echo error: task \"$TASK\" not found >&2
    exit 1
fi
echo 'HELLO'
cat "$PROMPT_FILE" - | \
    "$CONTAINER_ENGINE" run --rm -i -v "/output:/output" \
        --env-file "$ENV_FILE" "$IMAGE_NAME"
