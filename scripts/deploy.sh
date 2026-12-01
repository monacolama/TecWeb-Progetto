#!/usr/bin/env bash
# Copies the site to public_html on tecweb.studenti.math.unipd.it and fixes permissions.
# Requires the "tecweb" alias in ~/.ssh/config (see README) and must be run by the
# group member whose account hosts the project.
#
# Only files tracked by git are copied (minus docs, scripts, db and .github), so local files
# that are not in the repository never reach the server.
# php/config.php is NOT tracked: create it once directly on the server.

set -euo pipefail
cd "$(dirname "$0")/.."

git ls-files \
    | grep -v -E '^(docs/|scripts/|db/|\.github/)' \
    | grep -v -E '^(README\.md|\.gitignore|\.editorconfig|php/config\.example\.php)$' \
    > /tmp/tecweb-deploy-files.txt

rsync -avz --files-from=/tmp/tecweb-deploy-files.txt ./ tecweb:public_html/

# Folders 755, files 644 (readable by the web server, writable only by the owner)
ssh tecweb 'find ~/public_html -type d -exec chmod 755 {} + && find ~/public_html -type f -exec chmod 644 {} +'

echo "Done. Open the site from eduroam or through the tunnel and check it works."
