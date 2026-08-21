#!/bin/bash
set -e

ARCH=$1
PKG_NAME=mapcache-server
PKG_VERSION=1.0
WORKSPACE=${GITHUB_WORKSPACE:-/work}
OUTPUT_DIR="$WORKSPACE/output"

echo "=== [07] Packaging DEB for $ARCH ==="

mkdir -p "$OUTPUT_DIR"
PKG_DIR="/tmp/${PKG_NAME}_${PKG_VERSION}_${ARCH}"

# Create package directory structure
rm -rf "$PKG_DIR"
mkdir -p "$PKG_DIR"/DEBIAN
mkdir -p "$PKG_DIR/opt/mapserver"
mkdir -p "$PKG_DIR/opt/mapcache"
mkdir -p "$PKG_DIR/opt/mapserver/maps"
mkdir -p "$PKG_DIR/etc/mapcache"
mkdir -p "$PKG_DIR/etc/apache2/conf-available"
mkdir -p "$PKG_DIR/usr/lib/cgi-bin"
mkdir -p "$PKG_DIR/var/cache/mapcache"

# Copy compiled binaries
cp -r /opt/mapserver/* "$PKG_DIR/opt/mapserver/"
cp -r /opt/mapcache/* "$PKG_DIR/opt/mapcache/"
cp /opt/mapserver/bin/mapserv "$PKG_DIR/usr/lib/cgi-bin/"
cp /opt/mapcache/bin/mapcache.fcgi "$PKG_DIR/usr/lib/cgi-bin/"

# Copy config templates
cp "$WORKSPACE/config/mapcache.xml" "$PKG_DIR/etc/mapcache/"
cp "$WORKSPACE/config/mapcache.conf" "$PKG_DIR/etc/apache2/conf-available/"

# DEBIAN/control
cat > "$PKG_DIR/DEBIAN/control" <<EOF
Package: $PKG_NAME
Version: $PKG_VERSION
Section: web
Priority: optional
Architecture: $ARCH
Depends: apache2, libapache2-mod-fcgid, libcurl4, libpng16-16, libjpeg8, libfreetype6, libxml2, libsqlite3-0, libpcre3, libtiff6, libgeotiff5, libpq5, libgeos-c1v5, proj-bin, gdal-bin
Maintainer: mapcache-builder
Description: MapServer + MapCache tile caching server
 Includes MapServer 8.7-dev, MapCache, GDAL 3.14, PROJ 9.9, GEOS 3.12
 Supports WMS/WMTS/TMS tile caching with FastCGI auto-reload.
EOF

# postinst script
cat > "$PKG_DIR/DEBIAN/postinst" <<'POSTINST'
#!/bin/bash
set -e
chmod +x /usr/lib/cgi-bin/mapserv /usr/lib/cgi-bin/mapcache.fcgi
mkdir -p /var/cache/mapcache
chown www-data:www-data /var/cache/mapcache
a2enconf mapcache 2>/dev/null || true
echo "MapCache server installed. Configure /etc/mapcache/mapcache.xml then restart Apache."
POSTINST
chmod 755 "$PKG_DIR/DEBIAN/postinst"

# Build DEB package
dpkg-deb --build "$PKG_DIR" "$OUTPUT_DIR/${PKG_NAME}_${PKG_VERSION}_${ARCH}.deb"

echo "=== [07] Package created: $OUTPUT_DIR/${PKG_NAME}_${PKG_VERSION}_${ARCH}.deb ==="
ls -lh "$OUTPUT_DIR/"
