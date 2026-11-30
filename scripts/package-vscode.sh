#!/bin/sh
# Package the VS Code extension and bundle its production dependencies.
#
# vsce's npm dependency mode currently omits the local source root on this
# toolchain, so build the base package without dependencies and then add the
# production dependency tree reported by npm list.
#
# Usage: package-vscode.sh VERSION
set -eu

version=${1:?usage: package-vscode.sh VERSION}
root=$(CDPATH= cd -- "$(dirname -- "$0")/.." && pwd)
dist="$root/dist"
out="$dist/zov-vscode-$version.vsix"
rm -f "$out"
mkdir -p "$dist"

cd "$root/vscode"
npm pkg set version="$version"
npm install --package-lock-only --ignore-scripts
npm ci
npx vsce package --allow-missing-repository --no-dependencies --out "$out"

stage=$(mktemp -d)
trap 'rm -rf "$stage"' EXIT HUP INT TERM
mkdir -p "$stage/extension"
npm list --production --parseable --depth=99999 --loglevel=error > "$stage/deps.txt"
while IFS= read -r dep; do
    [ -n "$dep" ] || continue
    # npm --parseable may shorten the workspace segment, so match the
    # editor-relative suffix instead of the repository root.
    case "$dep" in
      */vscode/node_modules/*)
        rel=${dep#*/vscode/}
        ;;
      *)
        continue
        ;;
    esac
    src="$root/vscode/$rel"
    target="$stage/extension/$rel"
    if [ ! -d "$src" ]; then
        echo "missing production dependency: $src" >&2
        exit 1
    fi
    rm -rf "$target"
    mkdir -p "$(dirname "$target")"
    cp -R "$src" "$target"
done < "$stage/deps.txt"

if [ -d "$stage/extension/node_modules" ]; then
    (cd "$stage" && zip -q -r "$out" extension)
fi

test -s "$out"
unzip -l "$out" | grep -q 'extension/src/extension.js'
unzip -l "$out" | grep -q 'extension/node_modules/vscode-languageclient/package.json'
printf 'created %s\n' "$out"
