#!/usr/bin/env bash
set -euo pipefail

# Only fetch external packages requested by the build profile.
profile="$(dirname "$0")/wrt1900acs.config"
test -s "$profile"
selected() {
    grep -Fxq "CONFIG_PACKAGE_$1=y" "$profile"
}

if selected luci-app-internet-detector || selected internet-detector || selected internet-detector-mod-modem-restart; then
    git clone https://github.com/gSpotx2f/luci-app-internet-detector.git package/internet-detector
    git -C package/internet-detector checkout --detach 9841b91e434304f2121109c2d2c4fd4b17676ee1
fi
if selected luci-app-tailscale-community; then
    git clone https://github.com/Tokisaki-Galaxy/luci-app-tailscale-community.git package/tailscale-luci
    git -C package/tailscale-luci checkout --detach f808529b991d3c33c5239d5b468104f22a81d569
fi
if selected luci-theme-proton2025; then
    git clone --depth 1 https://github.com/ChesterGoodiny/luci-theme-proton2025.git package/luci-theme-proton2025
fi
if selected luci-theme-footstrap; then
    git clone --depth 1 https://github.com/VizzleTF/luci-theme-footstrap.git package/footstrap
fi

if selected luci-app-iperf3; then
    git clone --depth 1 https://github.com/Gevatter-Tod/luci-app-iperf3.git package/luci-app-iperf3
    sed -i 's#^include ../../luci.mk$#include $(TOPDIR)/feeds/luci/luci.mk#' package/luci-app-iperf3/Makefile
    grep -Fxq 'include $(TOPDIR)/feeds/luci/luci.mk' package/luci-app-iperf3/Makefile
fi
