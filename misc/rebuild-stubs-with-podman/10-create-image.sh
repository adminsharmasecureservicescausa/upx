#! /usr/bin/env bash
## vim:set ts=4 sw=4 et:
set -e; set -o pipefail
argv0=$0; argv0abs=$(readlink -fn "$0"); argv0dir=$(dirname "$argv0abs")

# create the image from Dockerfile
# using rootless podman

image=upx-stubtools-20210104-v1

podman build -t $image -f "$argv0dir/Dockerfile" "$argv0dir"

podman image list $image
podman image tree $image
