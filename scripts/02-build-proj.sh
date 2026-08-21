#!/bin/bash
set -e

echo "=== [02] Building PROJ 9.9.0 ==="
cd /opt/src

wget -q https://download.osgeo.org/proj/proj-9.9.0.tar.gz
tar xzf proj-9.9.0.tar.gz
cd proj-9.9.0
mkdir -p build && cd build

cmake .. \
  -DCMAKE_INSTALL_PREFIX=/opt/proj-9.9 \
  -DBUILD_TESTING=OFF \
  -DCMAKE_BUILD_TYPE=Release

make -j$(nproc)
make install

echo "=== [02] PROJ 9.9.0 built ==="
