#!/bin/bash
# draft-release.sh <dir>: makes the draft release from a build's files as ci/vm-build.sh leaves them
# in the bucket (package.zip, boot.img, vendor_boot.img, manifest-snapshot.xml, build-info.txt).
# The package gets the release's name. Run from a checkout of this repository, with gh signed in
# (GH_TOKEN) and GITHUB_REPOSITORY set.
#
# DRY_RUN=1 prints the name, the title and the notes, and makes and renames nothing.

set -euo pipefail
out=$1

# build-info.txt is read, not sourced: a value can hold spaces, as kernel= does.
incremental= lineage= android= variant= tags= date=
while IFS='=' read -r k v; do
  case $k in incremental|lineage|android|variant|tags|date) printf -v "$k" '%s' "$v" ;; esac
done < "$out/build-info.txt"
for v in incremental lineage android variant tags; do
  [ -n "${!v}" ] || { echo "build-info.txt has no $v" >&2; exit 1; }
done

day=$(TZ=Asia/Shanghai date +%Y%m%d)
n=$(gh release list --limit 100 --json tagName --jq "[.[] | select(.tagName | contains(\"Vanilla-$day\"))] | length")
stamp=$day$(printf %02d $((n + 1)))
# The title shows the day, and -<n> for a day's second and later releases
shown=$day; [ "$n" = 0 ] || shown=$day-$((n + 1))
name=LineageOS-gold-Unofficial-$lineage-Vanilla-$stamp
title="LineageOS $lineage | Unofficial | Android $android | $shown"

prev=$(gh release list --limit 20 --exclude-drafts --json tagName,isLatest --jq '.[0].tagName')
prevbody=$(gh release view "$prev" --json body --jq .body)
section() { printf '%s\n' "$prevbody" | awk -v h="## $1" '$0==h{p=1;next} /^## /{p=0} p'; }
# What changed in our repositories since the previous release, from the two builds' manifest snapshots.
# The kernel is a prebuilt repository in the main manifest now, its tag in the snapshot; releases before
# also carry the snapshot of the kernel sources build_kernel built from, which is left out here.
prevdir=$(mktemp -d)
gh release download "$prev" -D "$prevdir" -p manifest-snapshot.xml || true
if [ -f "$prevdir/manifest-snapshot.xml" ]; then
  commits=$(python3 ci/release-changes.py --old "$prevdir/manifest-snapshot.xml" --new "$out/manifest-snapshot.xml")
else
  commits="${prev##*-} has no manifest snapshot to compare with."
fi
rm -rf "$prevdir"

notes=$(mktemp)
{
  echo "Unofficial build: $variant, $tags. Not affiliated with Xiaomi, MediaTek or the LineageOS project."
  echo
  echo "| | |"
  echo "| --- | --- |"
  echo "| System | LineageOS $lineage (Android $android) |"
  echo "| Build | $date, incremental \`$incremental\` |"
  echo
  echo "## Changes"
  echo
  echo "Since [${prev##*-}](https://github.com/$GITHUB_REPOSITORY/releases/tag/$prev):"
  echo
  echo "- TODO"
  echo
  echo "Commits:"
  echo
  echo "$commits"
  echo
  echo "## Known issues"
  section "Known issues"
  prevnotes=$(section "Notes")
  if [ -n "${prevnotes//[[:space:]]/}" ]; then echo "## Notes"; printf '%s\n\n' "$prevnotes"; fi
  echo "## Installing"
  echo
  echo "See [Installing](https://github.com/$GITHUB_REPOSITORY#installing) in the README."
} > "$notes"

if [ -n "${DRY_RUN:-}" ]; then
  echo "name: $name"; echo "title: $title"; echo "--- notes ---"; cat "$notes"; rm -f "$notes"
  exit 0
fi

mv "$out/package.zip" "$out/$name.zip"
gh release create "$name" --draft --target main --title "$title" --notes-file "$notes" \
  "$out/$name.zip" "$out/boot.img" "$out/vendor_boot.img" "$out/manifest-snapshot.xml"
rm -f "$notes"
[ -z "${GITHUB_STEP_SUMMARY:-}" ] \
  || echo "Draft release [\`$name\`](https://github.com/$GITHUB_REPOSITORY/releases), incremental \`$incremental\`." >> "$GITHUB_STEP_SUMMARY"
