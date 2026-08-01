#!/bin/sh

# 1. Clear out the hidden autoconf cache that holds the dead /tmp paths
rm -rf autom4te.cache/

# 2. Regenerate the build system files cleanly
./autogen.sh

export CFLAGS='-DHAVE_KILLPG -DJOBS=0'
export CC="$WONDERFUL_TOOLCHAIN/toolchain/gcc-arm-none-eabi/bin/arm-none-eabi-gcc"

# 3. Configure the project with the cross-compiler
./configure --host=arm-none-eabi --disable-lineno --disable-memfd-create --disable-tee

if [ $CI ]; then
	echo 'In CI; skipping compile_commands.json generation.'
	exit 0
fi

# 4. Generate the compilation database while the paths are fresh
echo 'Generating compile_commands.json...'
make clean
make -n >make_dry_run.log
compiledb -p make_dry_run.log
rm make_dry_run.log
echo 'compile_commands.json generated. You may need to run make to generate some headers.'
