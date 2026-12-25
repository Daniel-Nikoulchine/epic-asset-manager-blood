#!/bin/sh
# The C compiler Blood calls (BLOOD_CC): clang that also finds the bundled wgpu-native.
# The program looks for the library in lib/ beside itself, then where it was built.
wgpu=$(cd "$(dirname "$0")" && pwd)/deps/wgpu
exec clang -DUI_LINUX_HAS_WGPU=1 -I"$wgpu/include" -L"$wgpu/lib" \
    -Wl,-rpath,'$ORIGIN/lib' -Wl,-rpath,"$wgpu/lib" "$@"
