#!/bin/sh
# Cloudflare Pages 只发布游戏文件。新增独立资源时，在下方补上文件名。
set -eu
mkdir -p dist
for file in index.html game.js summer.bin cover.jpg fan.mp4 THREE-LICENSE.txt; do
  if [ ! -s "$file" ]; then
    echo "Missing or empty game file: $file" >&2
    exit 1
  fi
  cp "$file" dist/
done
