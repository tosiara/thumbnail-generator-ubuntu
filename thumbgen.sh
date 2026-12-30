#!/bin/bash

if [ -z "$1" ]
then
	echo "Usage: $0 full_path_to_dir"
	exit 1
fi

DIR="$1"
mkdir -p "$HOME/.cache/thumbnails"

docker run --rm \
  --network none \
  --read-only --tmpfs /tmp \
  --cap-drop ALL \
  --user "$(id -u):$(id -g)" \
  -v "$DIR:$DIR:ro" \
  -v "$HOME/.cache/thumbnails:/cache/thumbnails" \
  -w "$DIR" \
  thumbgen -d . -r -s large -w "$(nproc)"

