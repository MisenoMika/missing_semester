#!/bin/bash
# used to compile all code in the current directory
CFLAGS="-Wall -g" 
CC=gcc
# shopt -s nullglob
for file in *.c; do
    if [ -f "$file" ]; then
        output="${file%.c}.exe"
        # shellcheck disable=SC2086
        $CC $CFLAGS -o "$output" "$file"
        echo "Compiled $file to $output"
    fi
done