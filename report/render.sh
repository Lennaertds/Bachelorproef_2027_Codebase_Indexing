#!/bin/bash
# Compileert de bachelorproef via Docker (image uit docker/Dockerfile) naar output/.
set -o nounset
set -o errexit

root="$(cd "$(dirname "$0")" && pwd)"
cd "$root"

if [ -x /usr/bin/podman ]; then
  container_cmd=/usr/bin/podman
  mount_opts=":Z"
else
  container_cmd="$(command -v docker)"
  mount_opts=
fi

"$container_cmd" build --tag bpimg --file docker/Dockerfile .
"$container_cmd" run --rm --volume "$root":/bp${mount_opts} bpimg \
  latexmk -file-line-error -interaction=nonstopmode -outdir=../output \
    -shell-escape -synctex=1 -xelatex bachproef/main.tex
