#!/usr/bin/env bash
# Pass/fail check of pauseo.app. Run before and after every web merge.
#   scripts/check_web.sh                      live site, pre-launch rules
#   scripts/check_web.sh --release            live site, launch rules (App Store link, banner, no "December 2026")
#   scripts/check_web.sh --base https://x.vercel.app [--release]   a preview deployment
# Exit code 0 = all checks passed, 1 = at least one failed.
set -uo pipefail
BASE="https://pauseo.app"; RELEASE=0
while [ $# -gt 0 ]; do
  case "$1" in
    --release) RELEASE=1 ;;
    --base) BASE="${2%/}"; shift ;;
    *) echo "unknown arg: $1"; exit 2 ;;
  esac; shift
done
APPSTORE="https://apps.apple.com/app/id6834943400"
fail=0; pass=0
ok()  { pass=$((pass+1)); }
bad() { fail=$((fail+1)); echo "FAIL  $*"; }
tmp=$(mktemp -d); trap 'rm -rf "$tmp"' EXIT

code() { curl -s -o /dev/null -m 20 -w '%{http_code}' "$1"; }

# 1. static files
for p in /robots.txt /sitemap.xml /llms.txt /og-image.png /favicon.png /style.css; do
  c=$(code "$BASE$p"); [ "$c" = 200 ] && ok || bad "$p -> $c"
done

# 2. www -> apex (live only)
if [ "$BASE" = "https://pauseo.app" ]; then
  loc=$(curl -sI -m 20 https://www.pauseo.app/ | awk -F': ' 'tolower($1)=="location"{print $2}' | tr -d '\r')
  [ "$loc" = "https://pauseo.app/" ] && ok || bad "www redirect -> '$loc'"
fi

# 3. every page from the sitemap
curl -s -m 20 "$BASE/sitemap.xml" > "$tmp/sitemap.xml"
pages=$(grep -oE '<loc>[^<]+' "$tmp/sitemap.xml" | sed 's/<loc>//')
[ -n "$pages" ] && ok || bad "sitemap has no <loc>"
n=0
for url in $pages; do
  n=$((n+1)); path="${url#https://pauseo.app}"; [ -z "$path" ] && path="/"
  f="$tmp/page$n.html"
  c=$(curl -s -m 20 -o "$f" -w '%{http_code}' "$BASE$path")
  [ "$c" = 200 ] || { bad "$path -> $c"; continue; }
  python3 -I - "$f" "$url" "$RELEASE" <<'PY' || fail=$((fail+1))
import json, re, sys
f, url, release = sys.argv[1], sys.argv[2], sys.argv[3] == "1"
h = open(f, encoding="utf-8").read()
errs = []
canon = re.search(r'<link rel="canonical" href="([^"]+)"', h)
if not canon or canon.group(1) != url: errs.append(f"canonical {canon.group(1) if canon else None} != {url}")
for lang in ("pl", "en", "x-default"):
    if f'hreflang="{lang}"' not in h: errs.append(f"missing hreflang {lang}")
if not re.search(r"<title>[^<]{10,}</title>", h): errs.append("missing/short <title>")
if 'name="description"' not in h: errs.append("missing meta description")
for b in re.findall(r'<script type="application/ld\+json">(.*?)</script>', h, re.S):
    try: json.loads(b)
    except Exception as e: errs.append(f"JSON-LD invalid: {e}")
banner = 'name="apple-itunes-app"' in h
if release:
    if not banner: errs.append("release: missing Smart App Banner")
    if re.search(r"(?<!\d )(grud\w* 2026|December 2026)|planowana na|planned for", h): errs.append("release: pre-launch wording left")
if errs:
    print("FAIL  " + url + "\n      " + "\n      ".join(errs)); sys.exit(1)
PY
  [ $? -eq 0 ] && ok
done

# 4. launch-only checks
if [ $RELEASE = 1 ]; then
  c=$(curl -s -o /dev/null -L -m 20 -w '%{http_code}' "$APPSTORE"); [ "$c" = 200 ] && ok || bad "App Store link -> $c (app not live yet?)"
  grep -q "$APPSTORE" <(curl -s -m 20 "$BASE/llms.txt") && ok || bad "llms.txt has no App Store link"
fi

echo "checked $n pages: $pass passed, $fail failed ($BASE, release=$RELEASE)"
[ $fail -eq 0 ]
