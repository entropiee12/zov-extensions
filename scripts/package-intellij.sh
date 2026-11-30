#!/bin/sh
# Package the IntelliJ/CLion plugin archive.
#
# Usage: package-intellij.sh VERSION
set -eu

version=${1:?usage: package-intellij.sh VERSION}
root=$(CDPATH= cd -- "$(dirname -- "$0")/.." && pwd)
dist="$root/dist"
mkdir -p "$dist"
out="$dist/zov-intellij-$version.zip"
rm -f "$out"

"$root/intellij/gradlew" -p "$root/intellij" clean buildPlugin -Pversion="$version"
cp "$root/intellij/build/distributions/zov-intellij-$version.zip" "$out"

test -s "$out"
printf 'created %s\n' "$out"