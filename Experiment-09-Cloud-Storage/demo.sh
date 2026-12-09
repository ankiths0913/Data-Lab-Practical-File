#!/usr/bin/env bash
set -euo pipefail

ROOT_USER="${NEXTCLOUD_ADMIN_USER:-datalab}"
ROOT_PASSWORD="${NEXTCLOUD_ADMIN_PASSWORD:-datalab123}"
HOST_PORT="${HOST_PORT:-8080}"
WEBDAV="http://localhost:${HOST_PORT}/remote.php/dav/files/${ROOT_USER}"

curl --fail --silent --show-error \
    --user "${ROOT_USER}:${ROOT_PASSWORD}" \
    --request MKCOL \
    "${WEBDAV}/data-lake" >/dev/null

curl --fail --silent --show-error \
    --user "${ROOT_USER}:${ROOT_PASSWORD}" \
    --request MKCOL \
    "${WEBDAV}/data-lake/raw" >/dev/null

curl --fail --silent --show-error \
    --user "${ROOT_USER}:${ROOT_PASSWORD}" \
    --upload-file sample-sales.csv \
    "${WEBDAV}/data-lake/raw/sample-sales.csv"

echo "Stored: data-lake/raw/sample-sales.csv"
curl --fail --silent --show-error \
    --user "${ROOT_USER}:${ROOT_PASSWORD}" \
    --request PROPFIND \
    --header "Depth: 1" \
    "${WEBDAV}/data-lake/raw" |
    grep -o 'sample-sales.csv' | head -1
