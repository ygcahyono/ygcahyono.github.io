#!/bin/bash
set -euo pipefail
cd "/Users/yogi/Projects/ygcahyono.github.io"
"/Users/yogi/miniconda3/bin/python3" scripts/build_journal_stats.py
# Folder-activity tiles: a failure here only staleness-flags that tile.
"/Users/yogi/miniconda3/bin/python3" scripts/build_folder_activity.py servecoach "/Users/yogi/Projects/servecoach" || echo "servecoach refresh failed" >&2
"/Users/yogi/miniconda3/bin/python3" scripts/build_folder_activity.py nanoclaw "/Users/yogi/Projects/nanoclaw" || echo "nanoclaw refresh failed" >&2
"/Users/yogi/miniconda3/bin/python3" scripts/build_folder_activity.py zomato-ai "/Users/yogi/Projects/zomato AI" || echo "zomato-ai refresh failed" >&2
# map-game reads its folder from a local file, kept out of this public repo.
MAP_GAME_DIR="$(cat "$HOME/.config/ygtc/map-game-dir" 2>/dev/null || true)"
if [ -n "$MAP_GAME_DIR" ]; then "/Users/yogi/miniconda3/bin/python3" scripts/build_folder_activity.py map-game "$MAP_GAME_DIR" || echo "map-game refresh failed" >&2; else echo "map-game skipped: ~/.config/ygtc/map-game-dir not set" >&2; fi
# Stage only the artifacts we own.
git add _data/journal_stats.json dashboard/journal dashboard/servecoach dashboard/nanoclaw dashboard/zomato-ai dashboard/map-game 2>/dev/null || true
if ! git diff --cached --quiet -- _data/journal_stats.json dashboard/journal dashboard/servecoach dashboard/nanoclaw dashboard/zomato-ai dashboard/map-game; then
  git commit -m "chore: refresh dashboard stats" -- _data/journal_stats.json dashboard/journal dashboard/servecoach dashboard/nanoclaw dashboard/zomato-ai dashboard/map-game
  # Pick up commits pushed from elsewhere, or the push is rejected.
  git pull --rebase --autostash || { git rebase --abort 2>/dev/null; exit 1; }
  git push
  echo "Pushed updated stats."
else
  echo "No changes to push."
fi
