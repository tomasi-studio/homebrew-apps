# List recipes
default:
    @just --list

# Point Formula/<name>.rb at the latest release of tomasi-studio/<name>
upgrade name:
    #!/usr/bin/env bash
    set -euo pipefail
    formula="Formula/{{name}}.rb"
    [ -f "$formula" ] || { echo "no such formula: $formula" >&2; exit 1; }
    tag="$(gh release view --repo "tomasi-studio/{{name}}" --json tagName -q .tagName)"
    version="${tag#v}"
    tmp="$(mktemp -d)"
    trap 'rm -rf "$tmp"' EXIT
    gh release download "$tag" --repo "tomasi-studio/{{name}}" --pattern "*.tar.gz" --dir "$tmp"
    sha="$(shasum -a 256 "$tmp"/*.tar.gz | cut -d' ' -f1)"
    sed -i '' \
      -e "s|^  version \".*\"|  version \"$version\"|" \
      -e "s|^  sha256 \".*\"|  sha256 \"$sha\"|" \
      "$formula"
    echo "{{name}} -> $version ($sha)"
    git --no-pager diff --stat -- "$formula"
