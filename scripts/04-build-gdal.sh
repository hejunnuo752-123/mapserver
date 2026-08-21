#!/bin/bash
set -e

echo "=== [04] Building GDAL 3.14.0 ==="
cd /opt/src

wget -q https://download.osgeo.org/gdal/3.14.0/gdal-3.14.0.tar.gz
tar xzf gdal-3.14.0.tar.gz
cd gdal-3.14.0
mkdir -p build && cd build

cmake .. \
  -DCMAKE_INSTALL_PREFIX=/opt/gdal-3.14 \
  -DPROJ_ROOT=/opt/proj-9.9 \
  -DGEOS_ROOT=/opt/geos-3.12 \
  -DBUILD_TESTING=OFF \
  -DBUILD_PYTHON_BINDINGS=OFF \
  -DCMAKE_BUILD_TYPE=Release

make -j$(nproc)
make install

echo "=== [04] GDAL 3.14.0 built ==="
