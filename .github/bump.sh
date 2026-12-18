#!/bin/bash
# Bump Casks/ks-cache-cleaner.rb to the latest ks-cache-cleaner release.
# Prints the new version when the cask changed, nothing when it is already current.
# Needs: gh (GH_TOKEN in CI), curl, shasum, BSD or GNU sed. Run from the tap root.
set -euo pipefail
repo=ks-arm/ks-cache-cleaner
cask=Casks/ks-cache-cleaner.rb

tag=$(gh api "repos/$repo/releases/latest" --jq .tag_name)   # skips drafts and prereleases
new=${tag#v}
[[ $new =~ ^[0-9]+(\.[0-9]+)*$ ]] || { echo "bad version in tag: $tag" >&2; exit 1; }
cur=$(sed -n 's/^  version "\(.*\)"$/\1/p' "$cask")
[[ $new == "$cur" ]] && exit 0
[[ $(printf '%s\n%s\n' "$cur" "$new" | sort -V | tail -1) == "$new" ]] || { echo "latest $new is older than cask $cur" >&2; exit 1; }

dmg="KS-Cache-Cleaner-$new.dmg"
assets=$(gh api "repos/$repo/releases/tags/$tag" --jq '.assets[].name')
grep -qx "$dmg" <<<"$assets" && grep -qx "$dmg.sha256" <<<"$assets" || { echo "release $tag lacks $dmg(.sha256)" >&2; exit 1; }

tmp=$(mktemp -d); trap 'rm -rf "$tmp"' EXIT
base="https://github.com/$repo/releases/download/$tag"
curl -fsSL -o "$tmp/$dmg" "$base/$dmg"
curl -fsSL -o "$tmp/$dmg.sha256" "$base/$dmg.sha256"
sha=$(shasum -a 256 "$tmp/$dmg" | cut -d' ' -f1)
[[ $sha == "$(cut -d' ' -f1 "$tmp/$dmg.sha256")" ]] || { echo "sha256 mismatch for $dmg" >&2; exit 1; }

sed -i.bak -e "s/^  version \".*\"$/  version \"$new\"/" -e "s/^  sha256 \".*\"$/  sha256 \"$sha\"/" "$cask" && rm "$cask.bak"
echo "$new"
