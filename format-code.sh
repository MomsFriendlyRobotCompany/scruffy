#!/bin/zsh

FORMAT=".clang-format"
URL="https://raw.githubusercontent.com/walchko/spacedock/refs/heads/main/clang-format.yml"

if [ ! -f "$FORMAT" ]; then
    echo "downloading $FORMAT"
    if ! curl -fsSL -o "$FORMAT" "$URL"; then
        echo "Download failed." >&2
        exit 1
    fi
    echo "success!"
fi

# clang-format --verbose --style=file:"$FORMAT" -i stdc/**/*.c libuv/**/*.c
clang-format --verbose -i src/**/*.h src/**/*.c examples/**/*.c