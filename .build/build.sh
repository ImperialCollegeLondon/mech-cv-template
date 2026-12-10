#!/usr/bin/env bash
# Builds the CV PDF and website from cv.md into _site/.
# Students: you do not need to edit this file.
set -euo pipefail
cd "$(dirname "$0")/.."

# Name = first line starting with "# " in cv.md
NAME=$(grep -m1 '^# ' cv.md | sed -e 's/^# *//' -e 's/[[:space:]]*$//')
NAME=${NAME:-CV}
# File name for the PDF, e.g. "Alex-Example-CV.pdf"
PDF="$(printf '%s' "$NAME" | tr -cs 'A-Za-z0-9' '-' | sed 's/^-*//;s/-*$//')-CV.pdf"

rm -rf _site && mkdir -p _site
[ -d images ] && cp -R images _site/

# PDF: Markdown -> Typst -> PDF
pandoc cv.md -f markdown -t typst --template .build/cv-template.typ \
  -M pagetitle="$NAME – CV" -o .build/cv.typ
typst compile --root . .build/cv.typ "_site/$PDF"
rm .build/cv.typ

# Website: Markdown -> HTML, with a "Download PDF" button
printf '<a class="pdf-link" href="%s">Download PDF</a>\n' "$PDF" > .build/pdf-link.html
cp .build/style.css _site/style.css
pandoc cv.md -f markdown -t html5 -s -c style.css \
  -M pagetitle="$NAME – CV" -M lang=en-GB \
  --include-before-body .build/pdf-link.html -o _site/index.html
rm .build/pdf-link.html

echo "Built _site/index.html and _site/$PDF"
