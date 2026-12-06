# Compilación cruzada para la Anbernic RG DS Plus (Rockchip RK3568: Cortex-A55),
# desde una PC x86_64 (scripts/build-rg-ds-plus.sh).
#   AARCH64_TOOLCHAIN_BIN: la carpeta de aarch64-linux-gnu-gcc
#   SDL2_DIR: la carpeta del SDL2Config.cmake de un SDL2 para aarch64 (solo
#   para enlazar: en la consola se usa el libSDL2 del sistema)
set(CMAKE_SYSTEM_NAME Linux)
set(CMAKE_SYSTEM_PROCESSOR aarch64)
set(TOOLCHAIN_BIN "$ENV{AARCH64_TOOLCHAIN_BIN}" CACHE PATH "carpeta de aarch64-linux-gnu-gcc")
set(CMAKE_C_COMPILER ${TOOLCHAIN_BIN}/aarch64-linux-gnu-gcc)
set(CMAKE_C_FLAGS_INIT "-mcpu=cortex-a55")
set(CMAKE_FIND_ROOT_PATH ${TOOLCHAIN_BIN}/../aarch64-linux-gnu)
set(CMAKE_FIND_ROOT_PATH_MODE_PROGRAM NEVER)
set(CMAKE_FIND_ROOT_PATH_MODE_LIBRARY BOTH)
set(CMAKE_FIND_ROOT_PATH_MODE_INCLUDE BOTH)
set(CMAKE_FIND_ROOT_PATH_MODE_PACKAGE BOTH)
