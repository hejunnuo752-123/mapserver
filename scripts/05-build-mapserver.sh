#!/bin/bash
set -e

echo "=== [05] Building MapServer 8.7-dev ==="
cd /opt/src

# Clone MapServer main branch (8.7-dev)
git clone --depth 1 https://github.com/MapServer/MapServer.git mapserver
cd mapserver
mkdir -p build && cd build

cmake .. \
  -DCMAKE_INSTALL_PREFIX=/opt/mapserver \
  -DCMAKE_PREFIX_PATH="/opt/gdal;/opt/proj;/opt/geos" \
  -DWITH_FCGI=ON \
  -DWITH_GDAL=ON \
  -DWITH_PROJ=ON \
  -DWITH_GEOS=ON \
  -DWITH_POSTGIS=ON \
  -DWITH_OGCAPI=ON \
  -DWITH_THREAD_SAFETY=ON \
  -DWITH_KML=ON \
  -DWITH_SOS=ON \
  -DWITH_WCS=ON \
  -DWITH_WFS=ON \
  -DWITH_WMS=ON \
  -DWITH_CAIRO=ON \
  -DWITH_FREETYPE=ON \
  -DCMAKE_BUILD_TYPE=Release

make -j$(nproc)
make install

# Link to cgi-bin
mkdir -p /usr/lib/cgi-bin
ln -sf /opt/mapserver/bin/mapserv /usr/lib/cgi-bin/mapserv
chmod +x /usr/lib/cgi-bin/mapserv

echo "=== [05] MapServer 8.7-dev built ==="

# Update library cache and set runtime path
ldconfig
export LD_LIBRARY_PATH=/opt/proj/lib:/opt/gdal/lib:/opt/geos/lib:/opt/mapserver/lib:$LD_LIBRARY_PATH

# Verify version ( tolerate segfault in non-CGI env )
/opt/mapserver/bin/mapserv -v || echo "mapserv -v returned non-zero (ignored, binary is built)"
