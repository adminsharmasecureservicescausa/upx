#! /usr/bin/env bash
## vim:set ts=4 sw=4 et:
set -e; set -o pipefail
argv0=$0; argv0abs=$(readlink -fn "$0"); argv0dir=$(dirname "$argv0abs")

# run an interactive shell in the image
# using rootless podman

image=upx-stubtools-20210104-v1

flags=( -ti --read-only --rm )
flags+=( --cap-drop=all )
flags+=( --network=none )
flags+=( --userns=keep-id )
flags+=( -w /home/upx )
flags+=( -e TERM=$TERM )
# NOTE: we mount the upx top-level directory read-write under /home/upx/src/upx
flags+=( -v "$argv0dir/../..:/home/upx/src/upx:rw" )

podman run ${flags[@]} $image bash -l

# now we can rebuild the UPX stubs:
#   cd /home/upx/src/upx/src/stub
#   # make sure that git is clean:
#   git diff .
#   make clean
#   # make sure that the stub files were deleted:
#   git status .
#   # rebuild
#   make all
#   # make sure that the stub files did rebuild correctly:
#   git diff .
