#!/bin/bash
# Ranger scope.sh — file preview script
# Uses kitty image protocol for image previews
# https://github.com/ranger/ranger/wiki/Preview-Scripts

set -o noclobber -o pipefail 2>/dev/null

# Paths
FILE_PATH="${1}"
PREVIEW_WIDTH="${2}"
PREVIEW_HEIGHT="${3}"
PREVIEW_XOFFSET="${4}"
PREVIEW_YOFFSET="${5}"
PREVIEW_IMAGE_ENABLED="${6}"

# File size check (max 5MB)
FILE_SIZE=$(stat -f%z "$FILE_PATH" 2>/dev/null || stat -c%s "$FILE_PATH" 2>/dev/null || echo "0")
if [[ "$FILE_SIZE" -gt 5242880 ]]; then
    echo "File too large for preview"
    exit 1
fi

# MIME type detection
MIMETYPE=$(file --mime-type -Lb "$FILE_PATH" 2>/dev/null)

handle_image() {
    # Preview images with kitty protocol
    if [[ "$PREVIEW_IMAGE_ENABLED" == "True" ]]; then
        kitty +kitten icat --silent --stdin no --transfer-mode file \
            --place "${PREVIEW_WIDTH}x${PREVIEW_HEIGHT}@${PREVIEW_XOFFSET}x${PREVIEW_YOFFSET}" \
            "$FILE_PATH" < /dev/null > /dev/tty
        exit 1
    fi
}

handle_extension() {
    case "${FILE_PATH##*.}" in
        # Archives
        a|ace|alz|arc|arj|bz|bz2|cab|cpio|deb|gz|iso|lha|lz|lzh|lzma|tar|tbz|tbz2|tgz|tlz|txz|tZ|tzo|war|xpi|xz|Z|zip)
            als -- "$FILE_PATH" 2>/dev/null || atool --list -- "$FILE_PATH" 2>/dev/null || bsdtar --list -- "$FILE_PATH" 2>/dev/null
            exit 1;;

        # PDFs
        pdf)
            pdftotext -l 10 -nopgbrk -q -- "$FILE_PATH" - | head -80
            exit 1;;

        # BitTorrent
        torrent)
            transmission-show -- "$FILE_PATH" 2>/dev/null
            exit 1;;

        # HTML
        htm|html|xhtml)
            w3m -dump "$FILE_PATH" 2>/dev/null | head -80
            exit 1;;

        # JSON
        json)
            python3 -m json.tool -- "$FILE_PATH" 2>/dev/null | head -80
            exit 1;;
    esac
}

handle_mime() {
    case "$MIMETYPE" in
        # Images
        image/*)
            handle_image
            exit 1;;

        # Videos
        video/*)
            ffmpegthumbnailer -i "$FILE_PATH" -o /tmp/ranger-preview.jpg -s 0 2>/dev/null
            handle_image
            exit 1;;

        # Audio
        audio/*)
            mediainfo "$FILE_PATH" 2>/dev/null || exiftool "$FILE_PATH" 2>/dev/null
            exit 1;;

        # OpenDocument
        application/vnd.oasis.opendocument.*)
            odt2txt "$FILE_PATH" 2>/dev/null | head -80
            exit 1;;

        # Office documents
        application/vnd.openxmlformats-officedocument.*)
            python3 -c "
import zipfile, xml.etree.ElementTree as ET, sys
z = zipfile.ZipFile('$FILE_PATH')
try:
    xml_content = z.read('word/document.xml')
    root = ET.fromstring(xml_content)
    ns = {'w': 'http://schemas.openxmlformats.org/wordprocessingml/2006/main'}
    for t in root.iter('{http://schemas.openxmlformats.org/wordprocessingml/2006/main}t'):
        if t.text: print(t.text, end=' ')
except: pass
" 2>/dev/null | head -80
            exit 1;;

        # Subtitle files
        application/x-subrip|text/x-subviewer|text/x-ssa|text/x-ass)
            cat "$FILE_PATH" | head -80
            exit 1;;
    esac
}

handle_extension
handle_mime

# Fallback: show file content
head -80 "$FILE_PATH"
