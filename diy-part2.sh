#!/usr/bin/env bash
set -euo pipefail

test -s .config

git clone --depth 1 https://github.com/ChesterGoodiny/luci-theme-proton2025.git package/luci-theme-proton2025
echo 'CONFIG_PACKAGE_luci-theme-proton2025=y' >> .config

git clone --depth 1 https://github.com/VizzleTF/luci-theme-footstrap.git package/footstrap
echo 'CONFIG_PACKAGE_luci-theme-footstrap=y' >> .config

git clone https://github.com/gSpotx2f/luci-app-internet-detector.git package/internet-detector
git -C package/internet-detector checkout --detach 9841b91e434304f2121109c2d2c4fd4b17676ee1
echo 'CONFIG_PACKAGE_internet-detector=y' >> .config
echo 'CONFIG_PACKAGE_luci-app-internet-detector=y' >> .config

# GuNanOvO Standard replaces the stock executable, retaining procd and UCI.
standard="$(dirname "$0")/tailscale"
pkg=package/feeds/packages/tailscale
test -f "$pkg/files/tailscale.init"
test -f "$pkg/files/tailscale.conf"
install -m644 "$standard/Makefile" "$pkg/Makefile"
install -m755 "$standard/tailscaled" "$pkg/tailscaled"
echo 'CONFIG_PACKAGE_tailscale=y' >> .config

git clone https://github.com/Tokisaki-Galaxy/luci-app-tailscale-community.git package/tailscale-luci
git -C package/tailscale-luci checkout --detach f808529b991d3c33c5239d5b468104f22a81d569
echo 'CONFIG_PACKAGE_luci-app-tailscale-community=y' >> .config

git clone --depth 1 https://github.com/Gevatter-Tod/luci-app-iperf3.git package/luci-app-iperf3
echo 'CONFIG_PACKAGE_luci-app-iperf3=y' >> .config
# Use the LuCI feed outside its source tree.
sed -i 's#^include ../../luci.mk$#include $(TOPDIR)/feeds/luci/luci.mk#' package/luci-app-iperf3/Makefile
grep -Fxq 'include $(TOPDIR)/feeds/luci/luci.mk' package/luci-app-iperf3/Makefile
