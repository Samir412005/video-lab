#!/bin/sh
set -e
cat chunks/part-* | base64 -d > game.zip
echo "50f1b6a09413d46d6f73977f25adcc653a631a2f01b697d80eddcf217066c3a9  game.zip" | sha256sum -c -
mkdir -p site
unzip -o -q game.zip -d site
ls -la site
