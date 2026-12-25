#!/bin/sh
# Builds build/epic-asset-manager. `./build.sh install` also puts it into ~/.local.
set -eu
cd "$(dirname "$0")"
[ -f pkg/ui/package.blood ] && [ -f deps/wgpu/lib/libwgpu_native.so ] || ./setup.sh
mkdir -p build/lib
BLOOD_CC=$PWD/cc.sh blood build desktop -o build/epic-asset-manager
cp deps/wgpu/lib/libwgpu_native.so build/lib/

if [ "${1:-}" = install ]; then
    id=io.github.achetagames.epic_asset_manager
    app=$HOME/.local/lib/epic-asset-manager
    share=${XDG_DATA_HOME:-$HOME/.local/share}
    mkdir -p "$app/lib" "$share/applications" "$share/icons/hicolor/scalable/apps"
    install -m 755 build/epic-asset-manager "$app/"
    install -m 644 build/lib/libwgpu_native.so "$app/lib/"
    install -m 644 "data/$id.svg" "$share/icons/hicolor/scalable/apps/"
    sed "s|^Exec=epic-asset-manager|Exec=\"$app/epic-asset-manager\"|" "data/$id.desktop" > "$share/applications/$id.desktop"
    echo "Installed. Look for Epic Asset Manager in your application menu."
fi
