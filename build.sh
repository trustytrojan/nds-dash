#!/bin/sh
compiledb make clean all -j
rm ../ndsx/libdash.a
ar rcs ../ndsx/libdash.a $(find src -type f -name '*.o')