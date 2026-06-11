 #! /bin/sh
 
OUTPUT_DIRECTORY="${OUTPUT_DIRECTORY:-${HOME}/junior-output}"
set -x -e
mkdir -p "$OUTPUT_DIRECTORY"
podman machine stop
podman machine rm -f
podman machine init --volume "${OUTPUT_DIRECTORY}:/output"
podman machine start
