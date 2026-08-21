#!/bin/bash
set -e

echo "=== [02] Building PROJ (main branch, dev version) ==="
cd /opt/src

# Clone from GitHub main branch (dev version, matches MS4W 5.2.0 PROJ 9.9-dev)
git clone --depth 1 https://github.com/OSGeo/PROJ.git proj
cd proj
mkdir -p build && cd build

cmake .. \
  -DCMAKE_INSTALL_PREFIX=/opt/proj \
  -DBUILD_TESTING=OFF \
  -DCMAKE_BUILD_TYPE=Release

make -j$(nproc)
make install

echo "=== [02] PROJ built ==="
