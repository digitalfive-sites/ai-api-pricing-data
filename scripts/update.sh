#!/usr/bin/env bash
# Copies the public data files from compareai.today into data/. Each file is checked before it replaces the last copy,
# so a failed or half-served download never overwrites good data.
set -euo pipefail

base="https://compareai.today"
tmp="$(mktemp -d)"
trap 'rm -rf "$tmp"' EXIT

fetch() { # <path on the site> <file in data/> <json|csv>
  curl -fsS --retry 3 --max-time 60 -o "$tmp/file" "$base/$1"
  if [[ $3 == json ]]; then
    jq -e 'type == "object"' "$tmp/file" > /dev/null
  else
    [[ $(wc -l < "$tmp/file") -gt 10 ]]
  fi
  mkdir -p "$(dirname "data/$2")"
  mv "$tmp/file" "data/$2"
}

fetch data/pricing.json pricing.json json
fetch data/pricing.csv pricing.csv csv
fetch check-log.json check-log.json json
fetch pricing-history/index.json price-changes.json json

# One snapshot of every model's price for each month on record.
for month in $(jq -r '.snapshots[]' data/price-changes.json); do
  [[ $month =~ ^[0-9]{4}-[0-9]{2}$ ]] || { echo "unexpected month: $month" >&2; exit 1; }
  fetch "pricing-history/$month.json" "history/$month.json" json
done
