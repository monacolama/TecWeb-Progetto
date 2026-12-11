#!/usr/bin/env bash
# Local checks before committing or deploying.
#   1. PHP syntax of every .php file
#   2. rules on the source files: relative links, no inline code, no external resources,
#      errors reported by the professor in past reviews (docs/errori-noti.md)
#   3. output of every page in the root (renders it with php -S): HTTP status, PHP warnings,
#      well-formed XML, one h1, length and uniqueness of <title> and meta description
# These checks do NOT replace the W3C validators and the accessibility tests.
# Usage: scripts/check.sh   (needs php with mbstring, curl and xmllint; xmllint is included in macOS)

set -u
cd "$(dirname "$0")/.."
status=0

# Prints an error and marks the whole run as failed, without stopping the other checks.
fail() {
    echo "ERROR: $1"
    status=1
}

# Length in characters (not bytes) of a UTF-8 text: accented letters count as one.
text_length() {
    php -r 'echo mb_strlen($argv[1], "UTF-8");' -- "$1"
}

for tool in php curl xmllint; do
    if ! command -v "$tool" > /dev/null; then
        echo "ERROR: $tool is not installed (needed by this script, see README)"
        exit 1
    fi
done
if ! php -r 'exit(function_exists("mb_strlen") ? 0 : 1);'; then
    echo "ERROR: the PHP extension mbstring is not installed (needed by this script)"
    exit 1
fi

echo "== 1. PHP syntax"
while IFS= read -r file; do
    if ! php -l "$file" > /dev/null; then
        status=1
    fi
done < <(find . -name "*.php" -not -path "./.git/*" -not -path "./node_modules/*")

echo "== 2. Source files"
sources=(--include=*.php --include=*.html --include=*.css --include=*.js --exclude-dir=node_modules --exclude-dir=.git)
markup=(--include=*.php --include=*.html --exclude-dir=node_modules --exclude-dir=.git)

if grep -rnE '(href|src|action)="/|url\(["'\'']?/|Location: */|https?://(localhost|127\.0\.0\.1)' "${sources[@]}" . ; then
    fail "use only relative links (docs/regole-progetto.md, rule 11)"
fi
if grep -rnE 'style="|<style|[[:space:]]on[a-z]+="' "${markup[@]}" . ; then
    fail "no inline styles, <style> blocks or on* attributes (docs/regole-progetto.md, rule 3)"
fi
# A <script> element without src contains inline code
if grep -rn '<script' "${markup[@]}" . | grep -v 'src=' ; then
    fail "no inline <script>: only js/script.js, loaded with src (docs/regole-progetto.md, rule 3)"
fi
if grep -rnE '<(script|link)[^>]*(src|href)="https?:' "${markup[@]}" . ; then
    fail "no external scripts or stylesheets (CDN): copy the files into the project (docs/regole-progetto.md, section 3)"
fi
if grep -rnE '(url\(|@import)[[:space:]]*["'\'']?https?:' --include=*.css css ; then
    fail "no external resources in the CSS (remote fonts, images, @import): copy the files into the project (docs/regole-progetto.md, section 3)"
fi
if grep -Hn '!important' css/print.css ; then
    fail "no !important in print.css: it starts from scratch (docs/errori-noti.md, A1)"
fi
# Catches element.style.x = ..., element.style = ..., setAttribute("style", ...) but not .styleSheets
if grep -rnE '\.style([^a-zA-Z]|$)|setAttribute\([[:space:]]*["'\'']style' --include=*.js --exclude-dir=node_modules js ; then
    fail "JavaScript must not change styles directly: use classList (docs/errori-noti.md, A4)"
fi
if grep -rnE 'tabindex="[1-9]' "${markup[@]}" . ; then
    fail "no positive tabindex: the tab order follows the DOM order (docs/errori-noti.md, E)"
fi
if grep -rnE 'outline[[:space:]]*:[[:space:]]*(none|0)[[:space:]]*(;|}|$)' --include=*.css css ; then
    fail "never remove the focus outline (docs/convenzioni/css.md, Link, focus e stati)"
fi
if grep -rnE 'font(-size)?[[:space:]]*:[^;]*[0-9]px' --include=*.css --exclude=print.css css ; then
    fail "font sizes in rem/em, never px (docs/convenzioni/css.md, Unità di misura)"
fi
if grep -rnE '^[[:space:]]*Options' --include=.htaccess --exclude-dir=.git . ; then
    fail "Options in .htaccess gives error 500 on the course server (docs/errori-noti.md, E)"
fi

echo "== 3. Output of the pages"
port=8099
output_dir=$(mktemp -d)
: > "$output_dir/titles.txt"
: > "$output_dir/descriptions.txt"

# Errors shown in the page (only here, for the check): on the real site they must never appear
php -d display_errors=1 -d error_reporting=-1 -d html_errors=0 -S "127.0.0.1:$port" > /dev/null 2>&1 &
server_pid=$!
sleep 1

for page in *.php; do
    output="$output_dir/${page%.php}.html"
    code=$(curl -s -o "$output" -w '%{http_code}' "http://127.0.0.1:$port/$page")

    if [ "$code" != "200" ]; then
        fail "$page answers with HTTP status $code instead of 200"
    fi
    if grep -nE '^(PHP )?(Warning|Notice|Deprecated|Fatal error|Parse error):' "$output" ; then
        fail "$page shows PHP errors or warnings"
    fi
    if grep -n '{{' "$output" ; then
        fail "$page has placeholders that were not replaced (check the template and buildPage())"
    fi
    if ! xmllint --noout "$output" 2> "$output_dir/xmllint-error.txt"; then
        cat "$output_dir/xmllint-error.txt"
        fail "$page is not well-formed XML"
        continue # the next checks need a well-formed page
    fi

    # local-name() finds the elements even if the page declares an XML namespace
    h1_count=$(xmllint --xpath 'count(//*[local-name()="h1"])' "$output")
    title=$(xmllint --xpath 'string(//*[local-name()="title"])' "$output")
    description=$(xmllint --xpath 'string(//*[local-name()="meta"][@name="description"]/@content)' "$output")

    if [ "$h1_count" != "1" ]; then
        fail "$page has $h1_count h1 elements instead of 1 (docs/regole-progetto.md, section 4)"
    fi
    if [ -z "$title" ] || [ "$(text_length "$title")" -gt 60 ]; then
        fail "$page: <title> empty or longer than 60 characters: \"$title\""
    fi
    if [ -z "$description" ] || [ "$(text_length "$description")" -gt 145 ]; then
        fail "$page: meta description empty or longer than 145 characters: \"$description\""
    fi
    echo "$title" >> "$output_dir/titles.txt"
    echo "$description" >> "$output_dir/descriptions.txt"
done

kill "$server_pid"
wait "$server_pid" 2> /dev/null # avoids the "Terminated" message

if sort "$output_dir/titles.txt" | uniq -d | grep . ; then
    fail "the same <title> is used by more than one page"
fi
if sort "$output_dir/descriptions.txt" | uniq -d | grep . ; then
    fail "the same meta description is used by more than one page"
fi
rm -rf "$output_dir"

if [ "$status" -eq 0 ]; then
    echo "All checks passed. Now validate with https://validator.w3.org/nu/ and test accessibility."
fi
exit "$status"
