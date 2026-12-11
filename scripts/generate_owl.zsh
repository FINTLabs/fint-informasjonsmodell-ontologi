#!/bin/zsh
set -eu
set -o pipefail

version=4.1.0
out=${0:A:h:h}/owl/$version
linkml_bin=${commands[linkml]:?Fant ikke linkml i PATH}
rdfpipe=${commands[rdfpipe]:-${linkml_bin:A:h}/rdfpipe}
[[ -x "$rdfpipe" ]] || { print -u2 "Fant ikke rdfpipe i PATH eller sammen med linkml"; exit 1; }

tmp=$(mktemp -d)
trap 'rm -rf -- "$tmp"' EXIT
git clone --quiet --depth 1 --branch "v$version" \
  https://github.com/FINTLabs/fint-informasjonsmodell-linkml.git "$tmp/model"

mkdir "$tmp/owl"
for schema in "$tmp"/model/src/*.yaml; do
  target="$tmp/owl/${schema:t:r}.owl.ttl"
  print -r -- "${schema:t} → ${target:t}"
  linkml generate owl --format ttl "$schema" | "$rdfpipe" -i turtle -o turtle - > "$target"
  [[ -s "$target" ]]
done

mkdir -p "$out"
mv -- "$tmp"/owl/*.owl.ttl "$out/"
print -r -- "Genererte ontologier i $out"
