#!/usr/bin/env sh
set -e
DIR=$(mktemp -d)
trap 'rm -rf "$DIR"' EXIT

dl_ver() {
    local ver=$1
    local url=https://github.com/git/git/archive/v${ver}.tar.gz
    local lfile=$DIR/git-src-v${ver}.tar.gz
    curl -fsSL --proto '=https' --tlsv1.2 -o "$lfile" "$url"
    local sum
    sum=$(sha256sum "$lfile" | awk '{print $1}')
    if ! printf '%s' "$sum" | grep -Eq '^[0-9a-f]{64}$'
    then
        echo "bad checksum for $url: '$sum'" >&2
        exit 1
    fi
    printf "  # %s\n" "$url"
    printf "  '%s': sha256:%s\n" "$ver" "$sum"
}

for v in "${@:-2.56.1}"; do
    dl_ver "$v"
done
