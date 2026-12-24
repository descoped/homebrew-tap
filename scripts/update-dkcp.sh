#!/bin/sh
# Updates Casks/dkcp.rb to a published release of descoped/dkcp: the version and the checksums from its SHA256SUMS.
#
#   scripts/update-dkcp.sh v0.1.0
set -eu

fail() {
  echo "update-dkcp: $1" >&2
  exit 1
}

[ $# -eq 1 ] || fail "usage: update-dkcp.sh v<version>"
version=${1#v}
echo "$version" | grep -Eq '^[0-9]+\.[0-9]+\.[0-9]+(-[0-9A-Za-z.-]+)?$' || fail "$1 is not a version"
cask=$(dirname "$0")/../Casks/dkcp.rb
sums=$(curl -fsSL "https://github.com/descoped/dkcp/releases/download/v$version/SHA256SUMS") ||
  fail "no published release v$version"

new=$(mktemp)
trap 'rm -f "$new"' EXIT
sed "s/^  version \".*\"/  version \"$version\"/" "$cask" >"$new"
for platform in darwin_arm64 linux_arm64 linux_amd64; do
  sum=$(echo "$sums" | awk -v file="dkcp_${version}_$platform.tar.gz" '$2 == file { print $1 }')
  echo "$sum" | grep -Eq '^[0-9a-f]{64}$' || fail "no checksum for $platform in SHA256SUMS"
  # The checksum of a platform is the last sha256 before its url.
  awk -v sum="$sum" -v platform="_$platform.tar.gz" '
    { line[NR] = $0 }
    /^ *sha256 "/ { last = NR }
    /^ *url "/ && index($0, platform) { sub(/"[0-9a-f]*"/, "\"" sum "\"", line[last]); found = 1 }
    END { for (i = 1; i <= NR; i++) print line[i]; exit !found }
  ' "$new" >"$new.next" || fail "no url for $platform in the cask"
  mv "$new.next" "$new"
done
cat "$new" >"$cask"
echo "Casks/dkcp.rb: $version"
