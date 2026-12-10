#!/usr/bin/env bash
# Preview the site locally before pushing to GitHub Pages.
# Usage: ./serve.sh [port]        (default port: 8000)
set -euo pipefail

cd "$(dirname "$0")"
PORT="${1:-8000}"
URL="http://localhost:$PORT/"

echo "Serving $(pwd) at $URL"
echo "Press Ctrl+C to stop."

# Open the browser once the server is up, if a desktop opener is available.
if command -v xdg-open >/dev/null 2>&1; then
	(sleep 1 && xdg-open "$URL" >/dev/null 2>&1) &
fi

exec python3 -m http.server "$PORT" --bind 127.0.0.1
