#!/usr/bin/env bash
set -euo pipefail

# Stage built VisualCast static files into xreport-magazine/public/visualcast/ for mxhan.com deployment.
# Does NOT run wrangler publish automatically; review diff or run xreport-magazine/scripts/pipeline.py --site-only.

PODCAST_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
SRC_SITE="${1:-$PODCAST_ROOT/output/site}"
XREPORT_ROOT="${2:-/Users/mengxionghan/workspace/xreport-magazine}"
DST_SITE="$XREPORT_ROOT/public/visualcast"

if [[ ! -f "$SRC_SITE/index.html" ]]; then
  echo "ERROR: $SRC_SITE/index.html not found. Build an episode first." >&2
  exit 1
fi

mkdir -p "$DST_SITE"
rsync -av --delete "$SRC_SITE/" "$DST_SITE/"
echo "Staged VisualCast static site to $DST_SITE"
