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

# These unused feed entries trigger recursive Kconfig dependencies on 24.10.
# The dnsdist source provides both dnsdist and dnsdist-full.
profile="$(dirname "$0")/wrt1900acs.config"
test -s "$profile"
if ! grep -Eq '^CONFIG_PACKAGE_(dnsdist(-full)?|snort3|openappid|knot-resolver)=[ym]$' "$profile"; then
    ./scripts/feeds uninstall dnsdist openappid snort3 knot-resolver
fi
