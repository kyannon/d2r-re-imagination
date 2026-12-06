#!/bin/bash
# Compila el port para la Anbernic RG DS Plus (BananaOS) en una PC x86_64 y
# arma dist/d2port-rg-ds-plus.zip, sin ningún archivo de Blizzard (se importan
# aparte: ports/rg-ds-plus/README-RG-DS-PLUS.txt).
#
# Necesita git, cmake, make, zip. El compilador y SDL2 para aarch64 se bajan a
# deps/ la primera vez (AARCH64_TOOLCHAIN_BIN y SDL2_AARCH64: los propios).
set -euo pipefail
root="$(cd "$(dirname "$0")/.." && pwd)"
deps="${DEPS:-$root/deps}"
mkdir -p "$deps"

if [ -z "${AARCH64_TOOLCHAIN_BIN:-}" ]; then
    tc="$deps/aarch64-linux-gnu"
    if [ ! -x "$tc/bin/aarch64-linux-gnu-gcc" ]; then
        git clone --depth 1 https://github.com/radcolor/aarch64-linux-gnu "$tc"
        # sus scripts del enlazador tienen la ruta de la PC donde se compiló
        for f in "$tc"/aarch64-linux-gnu/lib/*.so; do
            grep -q /home/runner "$f" 2>/dev/null &&
                sed -i "s|/home/runner/work/build-tools-gcc/build-tools-gcc/aarch64-linux-gnu/aarch64-linux-gnu/lib/|$tc/aarch64-linux-gnu/lib/|g" "$f"
        done
        # y su limits.h no sigue al de glibc (falta PATH_MAX)
        l=$(echo "$tc"/lib/gcc/aarch64-linux-gnu/*/include-fixed/limits.h)
        if ! grep -q "chain to glibc" "$l"; then
            { printf '/* chain to glibc limits.h */\n#ifndef _GCC_LIMITS_H_\n#define _GCC_LIMITS_H_\n#include_next <limits.h>\n#endif\n'; cat "$l"; } > "$l.tmp" && mv "$l.tmp" "$l"
        fi
    fi
    export AARCH64_TOOLCHAIN_BIN="$tc/bin"
fi

sdl="${SDL2_AARCH64:-$deps/sdl-aarch64}"
if [ ! -f "$sdl/lib/cmake/SDL2/SDL2Config.cmake" ]; then
    [ -d "$deps/SDL2" ] || git clone --depth 1 -b release-2.30.x https://github.com/libsdl-org/SDL.git "$deps/SDL2"
    cmake -S "$deps/SDL2" -B "$deps/SDL2/build-aarch64" -DCMAKE_TOOLCHAIN_FILE="$root/cmake/rg-ds-plus.cmake" \
        -DCMAKE_BUILD_TYPE=Release -DCMAKE_INSTALL_PREFIX="$sdl" -DSDL_STATIC=OFF -DSDL_TEST=OFF
    make -C "$deps/SDL2/build-aarch64" -j"$(nproc)" install
fi

build="$root/build-rg-ds-plus"
cmake -S "$root" -B "$build" -DCMAKE_TOOLCHAIN_FILE="$root/cmake/rg-ds-plus.cmake" \
    -DSDL2_DIR="$sdl/lib/cmake/SDL2" -DCMAKE_BUILD_TYPE=Release
cmake --build "$build" -j"$(nproc)" --target d2port

# El paquete: lo que va en /data/roms/ports de BananaOS (la misma forma que el
# de Batocera, así el importador lo encuentra con --destino)
pkg="$build/pkg"
rm -rf "$pkg"
game="$pkg/.data/d2port"
mkdir -p "$game"
cp "$build/d2port" "$game/"
"$AARCH64_TOOLCHAIN_BIN/aarch64-linux-gnu-strip" "$game/d2port"
cp "$root/tools/archivos-del-juego.txt" "$game/archivos.txt"
cp "$root/ports/rg-ds-plus/gamecontrollerdb.txt" "$root/ports/rg-ds-plus/README-RG-DS-PLUS.txt" "$game/"
cp "$root/ports/rg-ds-plus/Diablo II.sh" "$pkg/"
chmod +x "$pkg/Diablo II.sh" "$game/d2port"
ver=$(git -C "$root" rev-parse --short=12 HEAD 2>/dev/null || echo dev)
echo "$ver" > "$game/version.txt"
mkdir -p "$root/dist"
zip_name="d2port-rg-ds-plus-$ver.zip"
rm -f "$root"/dist/d2port-rg-ds-plus-*.zip
(cd "$pkg" && zip -qr "$root/dist/$zip_name" .data "Diablo II.sh")
echo "dist/$zip_name"
