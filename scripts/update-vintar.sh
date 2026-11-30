#!/usr/bin/env bash
set -euo pipefail
umask 077

cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.."
repo=natori-hrj/vintar
tag=$(gh release view --repo "$repo" --json tagName --jq .tagName)
[[ $tag =~ ^v[0-9]+\.[0-9]+\.[0-9]+$ ]]
version=${tag#v}

root=$(mktemp -d "${RUNNER_TEMP:-${TMPDIR:-/tmp}}/vintar-homebrew.XXXXXXXX")
trap 'rm -rf -- "$root"' EXIT
assets=(
  "vintar_${version}_Linux-64bit.tar.gz"
  "vintar_${version}_Linux-ARM64.tar.gz"
  "vintar_${version}_macOS-64bit.tar.gz"
  "vintar_${version}_macOS-ARM64.tar.gz"
)

args=(release download "$tag" --repo "$repo" --dir "$root")
for asset in "${assets[@]}"; do
  args+=(--pattern "$asset")
done
args+=(--pattern "vintar_${version}_checksums.txt")
gh "${args[@]}"

(
  cd "$root"
  sha256sum --check "vintar_${version}_checksums.txt" --ignore-missing --strict
  for asset in "${assets[@]}"; do
    gh attestation verify "$asset" --repo "$repo" \
      --signer-workflow natori-hrj/vintar/.github/workflows/vintar-release.yml >/dev/null
  done
)

hash_for() {
  local asset=$1 hash
  hash=$(awk -v name="$asset" '$2 == name || $2 == "*" name { print $1 }' \
    "$root/vintar_${version}_checksums.txt")
  [[ $hash =~ ^[0-9a-f]{64}$ ]]
  printf '%s' "$hash"
}

linux_amd64=$(hash_for "${assets[0]}")
linux_arm64=$(hash_for "${assets[1]}")
macos_amd64=$(hash_for "${assets[2]}")
macos_arm64=$(hash_for "${assets[3]}")

mkdir -p Formula
cat >Formula/vintar.rb <<EOF
class Vintar < Formula
  desc "Local OpenAPI inventory and reviewed security verification CLI"
  homepage "https://github.com/natori-hrj/vintar"
  version "$version"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/natori-hrj/vintar/releases/download/$tag/${assets[3]}"
      sha256 "$macos_arm64"
    else
      url "https://github.com/natori-hrj/vintar/releases/download/$tag/${assets[2]}"
      sha256 "$macos_amd64"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/natori-hrj/vintar/releases/download/$tag/${assets[1]}"
      sha256 "$linux_arm64"
    else
      url "https://github.com/natori-hrj/vintar/releases/download/$tag/${assets[0]}"
      sha256 "$linux_amd64"
    end
  end

  def install
    bin.install "vintar"
  end

  test do
    assert_equal "Vintar v#{version}", shell_output("#{bin}/vintar version").strip
  end
end
EOF

ruby -c Formula/vintar.rb
printf 'Prepared Vintar Homebrew formula %s.\n' "$tag"
