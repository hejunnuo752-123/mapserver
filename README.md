# MapCache DEB Package Builder

基于 GitHub Actions 自动编译 MapServer + MapCache，产出麒麟 Linux（x86_64 / arm64）的 DEB 部署包。

## 版本对齐

| 组件 | 版本 |
|-----|------|
| MapServer | 8.7-dev (main 分支) |
| MapCache | main 分支 |
| GDAL | 3.14.0 |
| PROJ | 9.9.0 |
| GEOS | 3.12.1 |
| Apache | 系统自带 2.4.x |

## 仓库结构

```
.
├── .github/workflows/build.yml    # GitHub Actions 配置
├── scripts/                       # 编译脚本
│   ├── 01-install-deps.sh
│   ├── 02-build-proj.sh
│   ├── 03-build-geos.sh
│   ├── 04-build-gdal.sh
│   ├── 05-build-mapserver.sh
│   ├── 06-build-mapcache.sh
│   └── 07-package.sh
├── config/                        # 配置模板
│   ├── mapcache.xml
│   └── mapcache.conf
└── README.md
```

## 使用方法

### 1. 触发编译

1. 打开 GitHub 仓库页面
2. 点击 **Actions** 标签
3. 选择 **Build MapCache DEB Packages**
4. 点击 **Run workflow** → 选择 main 分支 → Run

### 2. 下载 DEB 包

编译完成后：
1. 进入该次 Actions 运行详情
2. 页面底部 **Artifacts** 区域
3. 下载：
   - `mapcache-server-1.0-amd64`（x86_64 架构）
   - `mapcache-server-1.0-arm64`（ARM64 架构）

### 3. 安装到麒麟系统

```bash
# 安装 DEB 包
sudo dpkg -i mapcache-server_1.0_amd64.deb
sudo apt -f install   # 修复依赖

# 放置 mapfile
sudo cp your.map /opt/mapserver/maps/

# 修改 MapCache 配置
sudo vi /etc/mapcache/mapcache.xml

# 启用 Apache 配置并重启
sudo a2enconf mapcache
sudo systemctl restart apache2

# 验证
curl http://localhost/mapcache/demo
```

## 访问地址

| 服务 | URL |
|-----|-----|
| Demo | `http://localhost/mapcache/demo/wmts/{tileset}` |
| WMTS | `http://localhost/mapcache/wmts/1.0.0/{tileset}/default/WGS84/{z}/{y}/{x}.png` |
| WMS | `http://localhost/mapcache/service?SERVICE=WMS&REQUEST=GetMap&LAYERS={tileset}&...` |
| TMS | `http://localhost/mapcache/tms/1.0.0/{tileset}@WGS84/{z}/{x}/{y}.png` |

## 编译时间

- x86_64：约 20-30 分钟（原生编译）
- arm64：约 1-2 小时（QEMU 模拟）

## 热加载

包已配置 FastCGI + `auto_reload=true`，修改 `/etc/mapcache/mapcache.xml` 后保存即生效，无需重启 Apache。
