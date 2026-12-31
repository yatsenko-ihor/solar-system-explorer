#!/usr/bin/env bash
# Publish the app to a subfolder of the GitHub Pages site.
#   ./deploy.sh             commit and push to the site
#   ./deploy.sh --dry-run   the same without the commit and the push
# Only PAGES_DIR is replaced; the rest of the site is left alone.
# There is no build step: the committed files (HEAD) are published as they are.
set -eo pipefail

PAGES_REPO="${PAGES_REPO:-git@github.com:yatsenko-ihor/yatsenko-ihor.github.io.git}"
PAGES_DIR="${PAGES_DIR:-solar-system-explorer}"
PAGES_URL="https://yatsenko-ihor.github.io/$PAGES_DIR/"
# only what the page needs in the browser
SITE_FILES=(index.html src vendor textures models LICENSE)

DRY_RUN=0
case "${1:-}" in
    '') ;;
    --dry-run) DRY_RUN=1 ;;
    *) echo "Usage: $0 [--dry-run]" >&2; exit 2 ;;
esac

# an empty name or a path would delete more than the app's own folder
if [[ ! "$PAGES_DIR" =~ ^[A-Za-z0-9][A-Za-z0-9._-]*$ ]]; then
    echo "PAGES_DIR must be a plain folder name, got '$PAGES_DIR'" >&2
    exit 2
fi

cd "$(dirname "$0")"

if [[ -n "$(git status --porcelain -- "${SITE_FILES[@]}")" ]]; then
    echo 'Warning: uncommitted changes are NOT published.' >&2
fi

work="$(mktemp -d)"
trap 'rm -rf "$work"' EXIT
git clone --quiet --depth 1 "$PAGES_REPO" "$work"

rm -rf "${work:?}/$PAGES_DIR"
mkdir "$work/$PAGES_DIR"
git archive HEAD -- "${SITE_FILES[@]}" | tar -x -C "$work/$PAGES_DIR"
git -C "$work" add --all -- "$PAGES_DIR"

if git -C "$work" diff --cached --quiet; then
    echo "Nothing changed: $PAGES_URL"
    exit 0
fi

git -C "$work" diff --cached --stat
if ((DRY_RUN)); then
    echo 'Dry run: nothing was pushed.'
    exit 0
fi

source_commit="$(git rev-parse --short HEAD)"
git -C "$work" commit --quiet -m "deploy $PAGES_DIR from $source_commit"
git -C "$work" push --quiet
echo "Deployed. In a minute or two: $PAGES_URL"
