#!/usr/bin/env bash
# tests/build-deb.sh — build the sigmaos-doctor .deb and verify
# control fields, payload, and that the packaged script parses.
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
TMP="$(mktemp -d)"
trap 'rm -rf "$TMP"' EXIT

command -v dpkg-deb >/dev/null || { echo "SKIP: dpkg-deb not installed"; exit 0; }

DEB="$("${ROOT}/scripts/build-deb.sh" --output="$TMP" | tail -1)"
[[ -f "$DEB" ]] || { echo "FAIL: deb not produced: $DEB" >&2; exit 1; }

check_field() {
    local got
    got="$(dpkg-deb -f "$DEB" "$1")"
    [[ "$got" == "$2" ]] || { echo "FAIL: $1='$got' expected '$2'" >&2; exit 1; }
}
check_field Package sigmaos-doctor
check_field Architecture all
check_field Section utils
# bash is Essential:yes — the package must not declare a Depends on it.
[ -z "$(dpkg-deb -f "$DEB" Depends)" ] \
    || { echo "FAIL: unexpected Depends field" >&2; exit 1; }
[[ "$(dpkg-deb -f "$DEB" Version)" == *-* ]] \
    || { echo "FAIL: version lacks debian revision" >&2; exit 1; }

listing="$(dpkg-deb -c "$DEB")"
grep -q 'usr/bin/sigmaos-doctor' <<<"$listing" \
    || { echo "FAIL: binary missing" >&2; exit 1; }
grep -q 'usr/share/doc/sigmaos-doctor/copyright' <<<"$listing" \
    || { echo "FAIL: copyright missing" >&2; exit 1; }
grep -q 'usr/share/doc/sigmaos-doctor/changelog.Debian.gz' <<<"$listing" \
    || { echo "FAIL: changelog.Debian.gz missing" >&2; exit 1; }

mkdir -p "${TMP}/x"
dpkg-deb -x "$DEB" "${TMP}/x"
[[ -x "${TMP}/x/usr/bin/sigmaos-doctor" ]] \
    || { echo "FAIL: packaged script not executable" >&2; exit 1; }
bash -n "${TMP}/x/usr/bin/sigmaos-doctor" \
    || { echo "FAIL: packaged script fails bash -n" >&2; exit 1; }

# Version override must be honored.
DEB2="$(SIGMAOS_DEB_VERSION=2.0-3 "${ROOT}/scripts/build-deb.sh" --output="$TMP/v" | tail -1)"
dpkg-deb -f "$DEB2" Version | grep -qx '2.0-3' \
    || { echo "FAIL: SIGMAOS_DEB_VERSION not applied" >&2; exit 1; }

echo "PASS: build-deb.sh produced valid sigmaos-doctor .deb"
