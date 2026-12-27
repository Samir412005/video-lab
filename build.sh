#!/bin/sh
set -e
cat chunks/part-* | base64 -d > game.zip
echo "752d160b15548138cbf1ba9b53e6fb02d8cf6e0c46c851db0d4da4ba10be6b99  game.zip" | sha256sum -c -
mkdir -p site
unzip -o -q game.zip -d site
ls -la site
