#!/bin/sh
# Package the Zed extension source archive, including the Tree-sitter grammar.
#
# Usage: package-zed.sh VERSION [GRAMMAR_REVISION]
set -eu

version=${1:?usage: package-zed.sh VERSION}
grammar_rev=${2:-}
root=$(CDPATH= cd -- "$(dirname -- "$0")/.." && pwd)
dist="$root/dist"
stage="$dist/zov-zed-$version"
rm -rf "$stage"
mkdir -p "$stage/zed"

cp "$root/grammar.js" "$root/package.json" "$stage/"
cp -R "$root/zed/." "$stage/zed/"

set_toml() {
  key=$1
  value=$2
  file=$3
  sed -E "s|^${key} = .*|${key} = \"${value}\"|" "$file" > "$file.tmp"
  mv "$file.tmp" "$file"
}

set_toml version "$version" "$stage/zed/extension.toml"
if [ -n "$grammar_rev" ]; then
  set_toml rev "$grammar_rev" "$stage/zed/extension.toml"
fi

out="$dist/zov-zed-$version.tar.gz"
rm -f "$out"
tar -czf "$out" -C "$stage" grammar.js package.json zed
rm -rf "$stage"

test -s "$out"
printf 'created %s\n' "$out"