#!/bin/sh
# Installs or upgrades the Beacon plugin on a U30 Pro or F50 Pro. Run as root on the device.
# The package is only installed when it carries this project's signature.
set -e
KEY=/etc/apk/keys/beacon.pem
FILE=/tmp/beacon-install.apk
# The website always has the newest package. The mirrors keep a branch for hours but serve an exact commit at once, so the newest commit is looked up.
# cdn.jsdelivr.net and raw.githubusercontent.com are often unreachable in mainland China, so they come last.
REV=$(wget -q -T 10 -O - https://api.github.com/repos/Nan7Li/beacon/commits/dist 2>/dev/null | jsonfilter -e '@.sha' 2>/dev/null || true)
case "$REV" in ''|*[!0-9a-f]*) REV=dist ;; esac
SOURCES="https://beacon.stelloras.com/beacon.apk
https://gcore.jsdelivr.net/gh/Nan7Li/beacon@$REV/beacon.apk
https://testingcf.jsdelivr.net/gh/Nan7Li/beacon@$REV/beacon.apk
https://cdn.jsdelivr.net/gh/Nan7Li/beacon@$REV/beacon.apk
https://raw.githubusercontent.com/Nan7Li/beacon/$REV/beacon.apk"

[ "$(id -u)" = 0 ] || { echo "Run this as root." >&2; exit 1; }
if [ ! -x /usr/libexec/rpcd/mu300dash ] || [ ! -d /usr/libexec/unisoc-modem ]; then
    echo "Beacon needs the U30 Pro / F50 Pro firmware from github.com/kanoqwq/u30pro_openwrt. Nothing was changed." >&2
    exit 1
fi

had_key=1
[ -f "$KEY" ] || had_key=
finished=
clean() {
    rm -f "$FILE"
    [ -n "$finished$had_key" ] || rm -f "$KEY"
}
trap clean EXIT
trap 'exit 1' INT TERM

cat > "$KEY" <<'PEM'
-----BEGIN PUBLIC KEY-----
MFkwEwYHKoZIzj0CAQYIKoZIzj0DAQcDQgAEEjnnJyBT1X2Sv9tUh+wi8e/f6R2J
p0xBTIRGfZS9BZQpuI+ursvSolPY44kTHVSXn0iC2IZjS0eBWEo/V6UJlw==
-----END PUBLIC KEY-----
PEM

ready=
for url in $SOURCES; do
    echo "Downloading from $(echo "$url" | cut -d/ -f3) ..."
    if wget -q -T 20 -O "$FILE" "$url" && apk verify "$FILE" >/dev/null 2>&1; then ready=1; break; fi
done
[ -n "$ready" ] || { echo "Could not download a correctly signed package. Nothing was installed." >&2; exit 1; }

apk add --no-network "$FILE"
finished=1
case "$(grep '^u30app:' /etc/shadow | cut -d: -f2)" in
    ''|'!'*|'*'*) [ -t 0 ] && beacon-setup || true ;;
    *) echo "The app password was kept." ;;
esac
