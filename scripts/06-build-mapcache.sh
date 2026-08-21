#!/bin/bash
set -e

echo "=== [06] Building MapCache ==="
cd /opt/src

# Clone MapCache main branch
git clone --depth 1 https://github.com/MapServer/mapcache.git mapcache
cd mapcache
mkdir -p build && cd build

cmake .. \
  -DCMAKE_INSTALL_PREFIX=/opt/mapcache \
  -DCMAKE_PREFIX_PATH="/opt/gdal-3.14;/opt/geos-3.12" \
  -DWITH_FCGI=ON \
  -DWITH_APACHE=OFF \
  -DWITH_SQLITE=ON \
  -DWITH_PCRE=ON \
  -DWITH_GDAL=ON \
  -DWITH_GEOS=ON \
  -DCMAKE_BUILD_TYPE=Release

make -j$(nproc)
make install

# Link to cgi-bin
mkdir -p /usr/lib/cgi-bin
ln -sf /opt/mapcache/bin/mapcache.fcgi /usr/lib/cgi-bin/mapcache.fcgi
chmod +x /usr/lib/cgi-bin/mapcache.fcgi

echo "=== [06] MapCache built ==="
