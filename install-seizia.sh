#!/bin/sh
set -eu

version=${1:-latest}
destination=${SEIZIA_INSTALL_DIR:-"$HOME/.local/bin"}
if [ "$#" -gt 1 ]; then
    echo 'Usage: sh install-seizia.sh [vX.Y.Z]' >&2
    exit 1
fi
if [ "$version" != latest ] && ! printf '%s\n' "$version" | grep -Eq '^v[0-9]+\.[0-9]+\.[0-9]+(-[0-9A-Za-z.]+)?$'; then
    echo 'Specify a valid Seizia release tag.' >&2
    exit 1
fi

case "$(uname -s):$(uname -m)" in
    Linux:x86_64) asset=seizia-linux-x64 ;;
    Darwin:arm64) asset=seizia-macos-arm64 ;;
    Darwin:x86_64) asset=seizia-macos-x64 ;;
    *) echo 'This release supports Linux x64 and macOS arm64/x64.' >&2; exit 1 ;;
esac

if ! command -v curl >/dev/null 2>&1; then
    echo 'curl is required to download Seizia.' >&2
    exit 1
fi

repository=https://github.com/froiibn/seizia-rust-downloads
if [ "$version" = latest ]; then
    # GitHub's latest redirect selects a stable release without jq or Python.
    release_url=$(curl -q --fail --silent --show-error --head --location --proto '=https' --proto-redir '=https' --output /dev/null --write-out '%{url_effective}' "$repository/releases/latest") || {
        echo 'Could not check the latest Seizia release. Check your network connection and try again.' >&2
        exit 1
    }
    case "$release_url" in
        "$repository/releases/tag/"*) version=${release_url##*/} ;;
        *) echo 'The latest Seizia release information is invalid.' >&2; exit 1 ;;
    esac
    if ! printf '%s\n' "$version" | grep -Eq '^v[0-9]+\.[0-9]+\.[0-9]+$'; then
        echo 'The latest Seizia release information is invalid.' >&2
        exit 1
    fi
fi
# Resolve latest once, then pin the executable and checksum to the same release.
base="$repository/releases/download/$version"

mkdir -p "$destination"
staging=$(mktemp -d "$destination/.seizia.XXXXXXXX")
trap 'rm -f "$staging/seizia" "$staging/seizia.sha256" "$staging/install-marker"; rmdir "$staging"' EXIT
trap 'exit 1' HUP INT TERM

download() {
    curl -q --fail --silent --show-error --location --proto '=https' --proto-redir '=https' --output "$2" "$1"
}

download "$base/$asset" "$staging/seizia"
download "$base/$asset.sha256" "$staging/seizia.sha256"
expected=$(tr -d '\r\n' < "$staging/seizia.sha256")
if command -v sha256sum >/dev/null 2>&1; then
    actual=$(sha256sum "$staging/seizia")
else
    actual=$(shasum -a 256 "$staging/seizia")
fi
if [ "${actual%% *}" != "$expected" ]; then
    echo 'Checksum verification failed. Seizia was not installed.' >&2
    exit 1
fi
if [ -d "$destination/seizia" ]; then
    echo 'A directory already exists at the Seizia installation path.' >&2
    exit 1
fi
chmod 755 "$staging/seizia"
mv -f "$staging/seizia" "$destination/seizia"
printf '%s\n' seizia-public-v1 > "$staging/install-marker"
mv -f "$staging/install-marker" "$destination/.seizia-public-install"
printf 'Installed %s at %s/seizia\n' "$version" "$destination"
case ":$PATH:" in
    *":$destination:"*) ;;
    *) printf 'Add %s to PATH to run seizia by name.\n' "$destination" ;;
esac
