#!/bin/bash
set -e

echo "=== [04] Building GDAL (main branch, dev version) ==="
cd /opt/src

# Clone from GitHub main branch (dev version, matches MS4W 5.2.0 GDAL 3.14-dev)
git clone --depth 1 https://github.com/OSGeo/gdal.git gdal
cd gdal
mkdir -p build && cd build

cmake .. \
  -DCMAKE_INSTALL_PREFIX=/opt/gdal \
  -DPROJ_ROOT=/opt/proj \
  -DGEOS_ROOT=/opt/geos \
  -DBUILD_TESTING=OFF \
  -DBUILD_PYTHON_BINDINGS=OFF \
  -DCMAKE_BUILD_TYPE=Release

make -j$(nproc)
make install

echo "=== [04] GDAL built ==="
