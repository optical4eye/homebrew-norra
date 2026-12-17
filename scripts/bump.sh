#!/usr/bin/env bash
set -euo pipefail

cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.."
repo=optical4eye/norra
tag=${1:-}
tmp=$(mktemp -d "${TMPDIR:-/tmp}/norra.XXXXXXXX")
cleanup() {
  rm -f -- "$tmp"/*
  rmdir -- "$tmp" || printf 'Could not remove temporary directory %s.\n' "$tmp" >&2
}
trap cleanup EXIT

stable='^v[0-9]+\.[0-9]+\.[0-9]+$'
if [[ -n "$tag" && ! "$tag" =~ $stable ]]; then
  printf 'Expected a stable tag in vX.Y.Z format, got %s.\n' "$tag" >&2
  exit 1
fi

endpoint=latest
if [[ -n "$tag" ]]; then
  endpoint="tags/$tag"
fi
status=$(curl --silent --show-error --location --retry 3 --write-out '%{http_code}' \
  --output "$tmp/release.json" "https://api.github.com/repos/$repo/releases/$endpoint")
if [[ "$status" == 404 && -z "$tag" ]]; then
  printf 'No published stable release found for %s.\n' "$repo"
  exit 0
fi
if [[ "$status" != 200 ]]; then
  printf 'Release lookup for %s failed with HTTP %s.\n' "$endpoint" "$status" >&2
  exit 1
fi
published=$(jq -er 'select(.draft == false and .prerelease == false) | .tag_name' "$tmp/release.json") || {
  printf 'Expected a published stable release.\n' >&2
  exit 1
}
if [[ ! "$published" =~ $stable || ( -n "$tag" && "$tag" != "$published" ) ]]; then
  printf 'Unexpected release tag %s.\n' "$published" >&2
  exit 1
fi

tag=$published
base="https://github.com/$repo/releases/download/$tag"
archive="norra-$tag-macos-arm64.tar.gz"
for asset in SHA256SUMS "$archive"; do
  curl --fail --silent --show-error --location --retry 3 \
    --output "$tmp/$asset" "$base/$asset"
done
checksum=$(shasum -a 256 "$tmp/$archive" | cut -d ' ' -f 1)
expected=$(awk -v file="$archive" 'NF == 2 && $2 == file { print $1 }' "$tmp/SHA256SUMS")
if [[ ! "$checksum" =~ ^[0-9a-f]{64}$ || "$checksum" != "$expected" ]]; then
  printf 'Missing or invalid SHA-256 checksum for %s.\n' "$archive" >&2
  exit 1
fi

cat > "$tmp/norra.rb" <<FORMULA
class Norra < Formula
  desc "Terminal system monitor for Apple Silicon"
  homepage "https://github.com/$repo"
  url "$base/$archive"
  version "${tag#v}"
  sha256 "$checksum"
  license "MIT"

  livecheck do
    url :homepage
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :golden_gate

  def install
    bin.install "norra"
    pkgshare.install "LICENSE", "macmon-LICENSE"
  end

  test do
    assert_equal "norra #{version}", shell_output("#{bin}/norra --version").strip
  end
end
FORMULA

ruby -c "$tmp/norra.rb"
mkdir -p Formula
mv -- "$tmp/norra.rb" Formula/norra.rb
