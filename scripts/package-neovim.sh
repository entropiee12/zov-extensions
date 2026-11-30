#!/bin/sh
# Package the zov.nvim plugin archive with the bundled grammar and queries.
#
# Usage: package-neovim.sh VERSION
set -eu

version=${1:?usage: package-neovim.sh VERSION}
root=$(CDPATH= cd -- "$(dirname -- "$0")/.." && pwd)
dist="$root/dist"
plugin="$dist/zov.nvim"
rm -rf "$plugin" "$dist/zov-neovim-$version.tar.gz"
mkdir -p "$plugin"

for entry in lua plugin ftplugin syntax queries; do
  cp -R "$root/neovim/$entry" "$plugin/"
done
cp "$root/neovim/README.md" "$root/neovim/Makefile" "$plugin/"
cp "$root/grammar.js" "$plugin/"
cp "$root/LICENSE" "$plugin/"

sed -E "s|M.version = '[^']*'|M.version = '$version'|" \
  "$plugin/lua/zov/init.lua" > "$plugin/lua/zov/init.lua.tmp"
mv "$plugin/lua/zov/init.lua.tmp" "$plugin/lua/zov/init.lua"

out="$dist/zov-neovim-$version.tar.gz"
tar -czf "$out" -C "$dist" zov.nvim
rm -rf "$plugin"

test -s "$out"
printf 'created %s\n' "$out"