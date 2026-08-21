#!/bin/bash
set -e

echo "=== [03] Building GEOS 3.12.1 ==="
cd /opt/src

wget -q https://download.osgeo.org/geos/geos-3.12.1.tar.bz2
tar xjf geos-3.12.1.tar.bz2
cd geos-3.12.1
mkdir -p build && cd build

cmake .. \
  -DCMAKE_INSTALL_PREFIX=/opt/geos-3.12 \
  -DBUILD_TESTING=OFF \
  -DCMAKE_BUILD_TYPE=Release

make -j$(nproc)
make install

echo "=== [03] GEOS 3.12.1 built ==="
