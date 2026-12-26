#!/bin/sh
# Updates Formula/dddns.rb to a published release of descoped/dddns: the version, the addresses, and the checksums from
# its checksums.txt.
#
#   scripts/update-dddns.sh v0.3.3
set -eu

fail() {
  echo "update-dddns: $1" >&2
  exit 1
}

[ $# -eq 1 ] || fail "usage: update-dddns.sh v<version>"
version=${1#v}
echo "$version" | grep -Eq '^[0-9]+\.[0-9]+\.[0-9]+(-[0-9A-Za-z.-]+)?$' || fail "$1 is not a version"
formula=$(dirname "$0")/../Formula/dddns.rb
sums=$(curl -fsSL "https://github.com/descoped/dddns/releases/download/v$version/checksums.txt") ||
  fail "no published release v$version"

new=$(mktemp)
trap 'rm -f "$new" "$new.next"' EXIT
sed -e "s/^  version \".*\"/  version \"$version\"/" \
  -e "s|/dddns/releases/download/v[^/]*/|/dddns/releases/download/v$version/|" "$formula" >"$new"
for platform in Darwin_x86_64 Darwin_arm64; do
  sum=$(echo "$sums" | awk -v file="dddns_$platform.tar.gz" '$2 == file { print $1 }')
  echo "$sum" | grep -Eq '^[0-9a-f]{64}$' || fail "no checksum for $platform in checksums.txt"
  # The checksum of a platform is the next sha256 after its url.
  awk -v sum="$sum" -v platform="_$platform.tar.gz" '
    /^ *url "/ { mine = index($0, platform) }
    mine && /^ *sha256 "/ { sub(/"[0-9a-f]*"/, "\"" sum "\""); mine = 0; found = 1 }
    { print }
    END { exit !found }
  ' "$new" >"$new.next" || fail "no checksum for $platform in the formula"
  mv "$new.next" "$new"
done
cat "$new" >"$formula"
echo "Formula/dddns.rb: $version"
