#!/bin/sh
make clean all -j
rm libdash.a
ar rcs libdash.a $(find src -type f -name '*.o')