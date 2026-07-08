#!/usr/bin/env bash
# build-wallpaper-pack.sh — reproducibly build the hyprforge wallpaper release asset.
#
# The full 194-image pack (~1 GB) is shipped as a GitHub Release, NOT committed, so
# clones stay fast (only the curated shared/wallpapers/ set is in-repo). This script
# rebuilds the exact tarball that 06-wallpapers.sh downloads.
#
#   ./build-wallpaper-pack.sh [SRC_DIR] [OUT]
#     SRC_DIR  default: ~/Pictures/wallpapers
#     OUT      default: ./dist/hyprforge-wallpapers.tar
#
# Then:  gh release create wallpapers-v1 dist/hyprforge-wallpapers.tar
set -euo pipefail

SRC="${1:-$HOME/Pictures/wallpapers}"
OUT="${2:-dist/hyprforge-wallpapers.tar}"

c() { printf '\e[38;2;0;255;156m%s\e[0m\n' "$*"; }

[ -d "$SRC" ] || { echo "source dir not found: $SRC" >&2; exit 1; }
mkdir -p "$(dirname "$OUT")"

count=$(find "$SRC" -maxdepth 1 -type f \( -iname '*.jpg' -o -iname '*.jpeg' -o -iname '*.png' -o -iname '*.webp' \) | wc -l)
size=$(du -sh "$SRC" | cut -f1)
c "▸ packing $count wallpapers ($size) from $SRC"

# Deterministic tar: sorted names, flatten to a single dir, strip the source path.
# --transform drops the leading path so files extract straight into ~/Pictures/wallpapers.
find "$SRC" -maxdepth 1 -type f \( -iname '*.jpg' -o -iname '*.jpeg' -o -iname '*.png' -o -iname '*.webp' \) -printf '%f\n' \
	| LC_ALL=C sort \
	| tar --create --file "$OUT" --directory "$SRC" --no-recursion --files-from - \
	      --owner=0 --group=0 --mtime='@0' 2>/dev/null

outsize=$(du -sh "$OUT" | cut -f1)
c "▸ built $OUT ($outsize)"
c "▸ verify:  tar -tf $OUT | wc -l   →  should be $count"
c "▸ publish: gh release create wallpapers-v1 $OUT --title 'Wallpaper pack v1' --notes '$count anime + cyberpunk wallpapers'"
