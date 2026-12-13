#!/bin/sh
set -eu

destination=${1:?Usage: sh update-msu-mirror.sh /absolute/path/to/hacr}
archive_url=${HACR_MIRROR_ARCHIVE_URL:-https://github.com/hacr-lab/hacr-lab.github.io/releases/latest/download/hacr-msu.tar.gz}

case "$destination" in
    /*) ;;
    *) echo 'Use an absolute path to the dedicated mirror directory.' >&2; exit 1 ;;
esac
destination=${destination%/}
if [ -z "$destination" ] || [ ! -d "$destination" ] || [ -L "$destination" ]; then
    echo 'Create a dedicated mirror directory before running the updater.' >&2
    exit 1
fi
destination=$(cd "$destination" && pwd -P)

lock=$destination.hacr-update.lock
if ! mkdir "$lock"; then
    echo "Could not acquire mirror update lock at $lock" >&2
    exit 1
fi
stage=
trap '[ -z "$stage" ] || rm -rf "$stage"; rmdir "$lock"' EXIT
trap 'exit 1' HUP INT TERM

if [ ! -f "$destination/.hacr-mirror-revision" ] && [ -n "$(ls -A "$destination")" ]; then
    echo "Use an empty mirror directory for the first update: $destination" >&2
    exit 1
fi

stage=$(mktemp -d)
mkdir "$stage/site"
curl --fail --silent --show-error --location --proto '=https' --proto-redir '=https' \
    --connect-timeout 15 --max-time 120 --retry 2 --output "$stage/archive.tar.gz" "$archive_url"
tar -xzf "$stage/archive.tar.gz" --no-same-owner --no-same-permissions -C "$stage/site"
if [ ! -s "$stage/site/index.html" ] || [ ! -s "$stage/site/assets/main.css" ] ||
    [ ! -s "$stage/site/.hacr-mirror-revision" ]; then
    echo 'The downloaded archive is missing required mirror files.' >&2
    exit 1
fi

chmod -R u=rwX,go=rX "$stage/site"
rsync -rpt --delay-updates --delete-after "$stage/site/" "$destination/"
