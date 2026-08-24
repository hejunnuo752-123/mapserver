#!/bin/bash
set -e
export DEBIAN_FRONTEND=noninteractive

echo "=== [01] Installing system dependencies ==="

apt update
apt install -y \
  build-essential cmake git wget pkg-config \
  apache2 apache2-dev libapache2-mod-fcgid libfcgi-dev \
  libcurl4-openssl-dev libpng-dev libjpeg-dev libfreetype6-dev \
  libcairo2-dev libharfbuzz-dev libfribidi-dev libgif-dev \
  libxml2-dev libsqlite3-dev sqlite3 libpcre3-dev libtiff-dev libgeotiff-dev \
  libpq-dev libprotobuf-c-dev protobuf-c-compiler \
  libexempi-dev libxerces-c-dev librsvg2-dev libwebp-dev libopenjp2-7-dev \
  libpython3-dev swig \
  dpkg-dev

# Create working directories
mkdir -p /opt/src /opt/proj /opt/geos /opt/gdal /opt/mapserver /opt/mapcache

# Configure global library search path
cat > /etc/ld.so.conf.d/mapcache-builder.conf <<EOF
/opt/proj/lib
/opt/geos/lib
/opt/gdal/lib
/opt/mapserver/lib
/opt/mapcache/lib
EOF
ldconfig

echo "=== [01] Dependencies installed ==="
