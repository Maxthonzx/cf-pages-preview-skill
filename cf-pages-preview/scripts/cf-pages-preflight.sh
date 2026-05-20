#!/usr/bin/env bash
set -euo pipefail

ROOT="${1:-.}"

if [[ ! -d "$ROOT" ]]; then
  echo "ERROR: directory not found: $ROOT" >&2
  exit 1
fi

cd "$ROOT"

echo "== CF Pages preflight =="
echo "Project: $(pwd)"
echo

echo "== Entry candidates =="
find . -maxdepth 3 \
  -type f \( -name "index.html" -o -name "*.html" -o -name "package.json" \) \
  -not -path "./node_modules/*" \
  -not -path "./.git/*" \
  | sort
echo

echo "== Publish directory candidates =="
for dir in dist build out public; do
  if [[ -d "$dir" ]]; then
    size="$(du -sh "$dir" 2>/dev/null | awk '{print $1}')"
    entry="no index.html"
    [[ -f "$dir/index.html" ]] && entry="has index.html"
    echo "$dir ($size, $entry)"
  fi
done
echo

if [[ -f package.json ]]; then
  echo "== package.json scripts =="
  node -e '
const fs = require("fs");
const pkg = JSON.parse(fs.readFileSync("package.json", "utf8"));
const scripts = pkg.scripts || {};
for (const [name, command] of Object.entries(scripts)) {
  if (/build|deploy|preview|pages|export/i.test(name + " " + command)) {
    console.log(`${name}: ${command}`);
  }
}
' 2>/dev/null || echo "WARN: package.json exists but scripts could not be parsed"
  echo
fi

echo "== Sensitive keyword scan =="
if command -v rg >/dev/null 2>&1; then
  rg -n --hidden --glob '!node_modules/**' --glob '!.git/**' --glob '!*.lock' \
    'API_KEY|SECRET|TOKEN|Bearer|cookie|sk-[A-Za-z0-9]|PRIVATE_KEY|\.env' . || true
else
  grep -RInE 'API_KEY|SECRET|TOKEN|Bearer|cookie|sk-[A-Za-z0-9]|PRIVATE_KEY|\.env' . \
    --exclude-dir=node_modules --exclude-dir=.git || true
fi
echo

echo "== Wrangler =="
if command -v wrangler >/dev/null 2>&1; then
  wrangler --version || true
else
  echo "wrangler not found. Use npx wrangler or install it before deploying."
fi

