#!/usr/bin/env bash
set -euo pipefail

# Run from the ImmortalWrt source tree. The default profile uses standard feeds.
if [[ ${FANTASTIC_PACKAGES:-false} == true ]]; then
    git clone --depth 1 --branch 24.10 --recurse-submodules \
        https://github.com/fantastic-packages/packages.git fantastic_packages
    for feed in packages luci special; do
        path="$PWD/fantastic_packages/feeds/$feed"
        test -d "$path"
        printf 'src-link fantastic_packages_%s %s\n' "$feed" "$path" >> feeds.conf.default
    done
fi

./scripts/feeds update -a
./scripts/feeds install -a
