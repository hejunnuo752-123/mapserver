#!/bin/bash
set -e
export DEBIAN_FRONTEND=noninteractive

echo "=== [01] Installing system dependencies ==="

apt update
apt install -y \
  build-essential cmake git wget pkg-config \
  apache2 apache2-dev libapache2-mod-fcgid libfcgi-dev \
  libcurl4-openssl-dev libpng-dev libjpeg-dev libfreetype6-dev \
  libxml2-dev libsqlite3-dev libpcre3-dev libtiff-dev libgeotiff-dev \
  postgresql-server-dev-all \
  dpkg-dev

# Create working directories
mkdir -p /opt/src /opt/proj-9.9 /opt/geos-3.12 /opt/gdal-3.14 /opt/mapserver /opt/mapcache

echo "=== [01] Dependencies installed ==="
