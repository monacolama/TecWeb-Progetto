#!/usr/bin/env bash
# Local checks before committing or deploying.
#   1. PHP syntax of every .php file
#   2. links that are not relative, inline styles/scripts/event attributes
#   3. well-formed XML output of every page in the root (renders it with php -S)
# These checks do NOT replace the W3C validators and the accessibility tests.
# Usage: scripts/check.sh   (needs php, curl and xmllint; xmllint is included in macOS)

set -u
cd "$(dirname "$0")/.."
status=0

for tool in php curl xmllint; do
    if ! command -v "$tool" > /dev/null; then
        echo "ERROR: $tool is not installed (needed by this script, see README)"
        exit 1
    fi
done

echo "== 1. PHP syntax"
while IFS= read -r file; do
    if ! php -l "$file" > /dev/null; then
        status=1
    fi
done < <(find . -name "*.php" -not -path "./.git/*" -not -path "./node_modules/*")

echo "== 2. Relative links and separation of content/presentation/behaviour"
sources=(--include=*.php --include=*.html --include=*.css --include=*.js --exclude-dir=node_modules --exclude-dir=.git)
if grep -rnE '(href|src|action)="/|url\(["'\'']?/|Location: */|https?://(localhost|127\.0\.0\.1)' "${sources[@]}" . ; then
    echo "ERROR: use only relative links (see docs/regole-progetto.md, rule 11)"
    status=1
fi
if grep -rnE 'style="|<style|[[:space:]]on[a-z]+="|<script>' --include=*.php --include=*.html --exclude-dir=node_modules --exclude-dir=.git . ; then
    echo "ERROR: no inline styles, <style>, <script> blocks or on* attributes (see docs/regole-progetto.md, rule 3)"
    status=1
fi

echo "== 3. Well-formed XML output"
port=8099
php -S "127.0.0.1:$port" > /dev/null 2>&1 &
server_pid=$!
sleep 1
for page in *.php; do
    if ! curl -s "http://127.0.0.1:$port/$page" | xmllint --noout - 2> /tmp/xmllint-error.txt; then
        echo "ERROR in $page:"
        cat /tmp/xmllint-error.txt
        status=1
    fi
done
kill "$server_pid"

if [ "$status" -eq 0 ]; then
    echo "All checks passed. Now validate with https://validator.w3.org/nu/ and test accessibility."
fi
exit "$status"
