#!/usr/bin/env bash
set -euo pipefail

src="$(dirname "$0")/files"
install -Dm644 "$src/openwrt-tailscale.pub" files/etc/opkg/keys/dfd36c0dc80ef7fe
install -Dm755 "$src/98-tailscale-feed" files/etc/uci-defaults/98-tailscale-feed
install -Dm755 "$src/99-vector-settings" files/etc/uci-defaults/99-vector-settings
if grep -Fxq 'CONFIG_PACKAGE_luci-theme-footstrap=y' .config; then
    install -Dm755 "$src/40-luci-theme" files/etc/uci-defaults/40-luci-theme
fi
install -Dm755 "$src/etc/profile.d/99-router-motd.sh" files/etc/profile.d/99-router-motd.sh
install -Dm755 "$src/usr/bin/router-status" files/usr/bin/router-status
