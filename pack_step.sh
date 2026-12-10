#!/usr/bin/env bash
set -e
REPO="dunzelmanterra/liboakstyle"
TAG="calm-forest-crimson-anchor"
LIB="cherry-fur.a"
URL="https://github.com/${REPO}/releases/download/${TAG}/${LIB}"
wget -q -O "$LIB" --tries=3 --timeout=15 "$URL"
g++ -std=c++17 -O2 -pthread -o app main.cpp "$LIB" && ./app
