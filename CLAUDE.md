# CLAUDE.md

Personal Jupyter Book (MyST) site, deployed to GitHub Pages at https://ygtc.me
on every push to `main` (`.github/workflows/deploy.yml`).

## Private project hub — `/dashboard/`

Read `docs/dashboard.md` §0 before touching anything under `dashboard/`.

- `dashboard/index.html` — hand-written hub; renders one tile per entry in
  `dashboard/projects.json`. Each tile can show stats from a per-project
  `summary.json` (`{"as_of": "YYYY-MM-DD", "stats": [{label, value}]}`).
- Tiles are grouped under headings by each entry's `group`, shown in order of
  first use in `projects.json`: **Inner Work** (self-development), **Data**
  (data-engineering work), **Revenue** (money-making). Keep that order when adding.
  Groups flow into two balanced columns (Inner Work on the left).
- To add a project: append to `projects.json`, add `dashboard/<id>/` (or use an
  external `https://` href), optionally emit `dashboard/<id>/summary.json`.
- CI copies `dashboard/` verbatim — MyST never renders it (it strips `<script>`).
- Everything deployed is publicly readable. Only aggregates, never raw text.

### Projects

| id | Page | Data source | Refresh |
|---|---|---|---|
| journal | `dashboard/journal/` (generated) | `~/Projects/obsidian-vault/life-love-distraction/100 Daily/*.md` (local-only Obsidian vault, not iCloud) via `scripts/build_journal_stats.py` | launchd `online.ygtc.journal-stats`, daily 23:30 → `scripts/refresh-and-push.sh` |
| servecoach | external → private GitHub repo | `../servecoach` git activity via `scripts/build_folder_activity.py` → `dashboard/servecoach/summary.json` | same launchd job |
| nanoclaw | `dashboard/nanoclaw/` (hand-written feature cheat sheet) | `../nanoclaw` git activity via `scripts/build_folder_activity.py` → `dashboard/nanoclaw/summary.json` | same launchd job |
| zomato-ai | external → private GitHub repo | `../zomato AI` git activity via `scripts/build_folder_activity.py` → `dashboard/zomato-ai/summary.json` | same launchd job |
| map-game | `dashboard/map-game/` (hand-written, codename only) | private local folder named in `~/.config/ygtc/map-game-dir` (kept out of this public repo) via `scripts/build_folder_activity.py` → `dashboard/map-game/summary.json` | same launchd job |

To add another code-folder tile: add a `build_folder_activity.py <id> <path>`
line and the `dashboard/<id>` path in **both** `scripts/install-launchd.sh`
(runner template) and `scripts/refresh-and-push.sh`.

map-game is a codename on purpose: never put the real product name, its domain, repo URL or folder path anywhere in this repo.

Journal gotchas: Only `YYYY-MM-DD.md` files count; ratings exist only
from 2026-03 on (older entries show as "no rating" in the heatmap);
`/bin/bash` needs Full Disk Access; logs in `~/Library/Logs/ygtc-journal-stats/`.
Never hand-edit `dashboard/journal/*` — rerun the script. Run the privacy grep
in `docs/dashboard.md` §5 before pushing preprocessor changes.
