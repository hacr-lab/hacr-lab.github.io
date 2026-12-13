#!/bin/sh
set -eu

output=${1:?Usage: sh _deploy/build-msu-archive.sh /absolute/path/hacr-msu.tar.gz}
case "$output" in
    /*) ;;
    *) echo 'Use an absolute archive path.' >&2; exit 1 ;;
esac

cd "$(git -C "$(dirname "$0")" rev-parse --show-toplevel)"
stage=$(mktemp -d)
trap 'rm -rf "$stage"' EXIT
trap 'exit 1' HUP INT TERM

JEKYLL_ENV=production bundle exec jekyll build --disable-disk-cache \
    --config _config.yml,_deploy/msu.yml --destination "$stage/site"
git rev-parse HEAD > "$stage/site/.hacr-mirror-revision"
COPYFILE_DISABLE=1 tar -czf "$stage/archive.tar.gz" --exclude='./CNAME' -C "$stage/site" .
mv "$stage/archive.tar.gz" "$output"
