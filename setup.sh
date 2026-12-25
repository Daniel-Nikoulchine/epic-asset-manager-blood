#!/bin/sh
# Fetches what Blood's package manager can't: the UI packages as local source (Blood 0.0.23
# refuses the Linux UI's C code from a fetched package) and the wgpu-native library it draws with.
# Usage: ./setup.sh [path to a Blood checkout at v0.0.23]
set -eu
cd "$(dirname "$0")"
tag=v0.0.23
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT

if [ ! -f pkg/ui/package.blood ]; then
    blood_src=${1:-}
    if [ -z "$blood_src" ]; then
        blood_src=$tmp/blood
        git clone --quiet --depth 1 --branch "$tag" https://github.com/anomalyco/blood "$blood_src"
    fi
    mkdir -p pkg
    cp "$blood_src/LICENSE" pkg/LICENSE
    cp -r "$blood_src/pkg/abi" "$blood_src/pkg/verify" "$blood_src/pkg/ui" pkg/
    # Folders with a manifest of their own are other packages; keep the ones workspace.blood lists.
    find pkg/ui -mindepth 2 -name package.blood | while read -r manifest; do
        dir=$(dirname "$manifest")
        grep -q "\"$dir\"" workspace.blood || rm -rf "$dir"
    done
fi

if [ ! -f deps/wgpu/lib/libwgpu_native.so ]; then
    version=v29.0.1.1
    case $(uname -m) in
        x86_64) arch=x86_64 sum=95a4d90c071005a98d03eab348beaa6b07e16eb00d1dcdb9f8348f75eb97ec5a ;;
        *) echo "Download wgpu-native $version for $(uname -m) into deps/wgpu yourself." >&2; exit 1 ;;
    esac
    curl -fsSL -o "$tmp/wgpu.zip" \
        "https://github.com/gfx-rs/wgpu-native/releases/download/$version/wgpu-linux-$arch-release.zip"
    echo "$sum  $tmp/wgpu.zip" | sha256sum -c --quiet
    mkdir -p deps/wgpu
    unzip -q -o "$tmp/wgpu.zip" -d deps/wgpu
fi
echo "Ready. Build with ./build.sh"
