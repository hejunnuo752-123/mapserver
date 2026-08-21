#!/bin/bash
set -e

echo "=== [03] Building GEOS (main branch) ==="
cd /opt/src

# Clone from GitHub main branch
git clone --depth 1 https://github.com/libgeos/geos.git geos
cd geos
mkdir -p build && cd build

cmake .. \
  -DCMAKE_INSTALL_PREFIX=/opt/geos \
  -DBUILD_TESTING=OFF \
  -DCMAKE_BUILD_TYPE=Release

make -j$(nproc)
make install

echo "=== [03] GEOS built ==="
