#!/bin/sh
# Build Android x86 (32-bit) and x86_64 (64-bit) bionic binaries.
# Requires the Android NDK clang wrappers in PATH, or set
# BIONIC_X86_CC / BIONIC_X86_64_CC to their full paths.
set -eu

ROOT=$(CDPATH= cd -- "$(dirname -- "$0")/.." && pwd)
ANDROID_API=${ANDROID_API:-21}
BIONIC_X86_CC=${BIONIC_X86_CC:-i686-linux-android${ANDROID_API}-clang}
BIONIC_X86_64_CC=${BIONIC_X86_64_CC:-x86_64-linux-android${ANDROID_API}-clang}

for cc in "$BIONIC_X86_CC" "$BIONIC_X86_64_CC"; do
    if ! command -v "$cc" >/dev/null 2>&1; then
        printf 'missing Android NDK compiler: %s\n' "$cc" >&2
        printf 'install the NDK or set BIONIC_X86_CC / BIONIC_X86_64_CC\n' >&2
        exit 1
    fi
done

make -C "$ROOT" clean
make -C "$ROOT" android-x86-both \
    BIONIC_X86_CC="$BIONIC_X86_CC" \
    BIONIC_X86_64_CC="$BIONIC_X86_64_CC"

file "$ROOT/freecode-x86" "$ROOT/kmodels-x86" \
     "$ROOT/freecode-x86_64" "$ROOT/kmodels-x86_64"
printf 'android x86 + x86_64 bionic builds ok\n'
