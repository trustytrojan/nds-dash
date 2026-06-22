#!/bin/sh
export CFLAGS='-DHAVE_KILLPG -DJOBS=0'
export CC="$WONDERFUL_TOOLCHAIN/toolchain/gcc-arm-none-eabi/bin/arm-none-eabi-gcc"
./configure --host=arm-none-eabi --disable-lineno --disable-memfd-create --disable-tee
compiledb -n make