#!/bin/sh
# Fetches what Blood's package manager can't: the UI packages as local source (Blood
# refuses the Linux UI's C code from a fetched package) and the wgpu-native library it draws with.
# Usage: ./setup.sh [path to a Blood checkout matching workspace.blood]
set -eu
cd "$(dirname "$0")"
version=$(sed -n 's/^ *toolchain: "\([^"]*\)".*/\1/p' workspace.blood)
tag=v${version:?missing toolchain in workspace.blood}
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT

refresh=0
packages="abi color gpu motion verify ui"
for package in $packages; do
    [ -f "pkg/$package/package.blood" ] || refresh=1
done
if [ "$refresh" = 1 ] || [ "$(cat pkg/.blood-tag 2>/dev/null || true)" != "$tag" ]; then
    blood_src=${1:-}
    if [ -z "$blood_src" ]; then
        blood_src=$tmp/blood
        git clone --quiet --depth 1 --branch "$tag" https://github.com/anomalyco/blood "$blood_src"
    fi
    mkdir -p pkg "$tmp/packages"
    cp "$blood_src/LICENSE" pkg/LICENSE
    for package in $packages; do
        cp -r "$blood_src/pkg/$package" "$tmp/packages/"
    done
    for package in $packages; do
        rm -rf "pkg/$package"
        mv "$tmp/packages/$package" pkg/
    done
    # Folders with a manifest of their own are other packages; keep the ones workspace.blood lists.
    find pkg/ui -mindepth 2 -name package.blood | while read -r manifest; do
        dir=$(dirname "$manifest")
        grep -q "\"$dir\"" workspace.blood || rm -rf "$dir"
    done
    echo "$tag" > pkg/.blood-tag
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
