#!/usr/bin/env bash
set -euo pipefail

CONTAINER_NAME="datalab-nextcloud"
VOLUME_NAME="datalab-nextcloud-data"
HOST_PORT="${HOST_PORT:-8080}"
ADMIN_USER="${NEXTCLOUD_ADMIN_USER:-datalab}"
ADMIN_PASSWORD="${NEXTCLOUD_ADMIN_PASSWORD:-datalab123}"

if ! docker info >/dev/null 2>&1; then
    echo "Docker is not running."
    exit 1
fi

if docker ps -a --format '{{.Names}}' | grep -Fxq "$CONTAINER_NAME"; then
    docker rm -f "$CONTAINER_NAME" >/dev/null
fi

docker volume create "$VOLUME_NAME" >/dev/null
docker run --detach \
    --name "$CONTAINER_NAME" \
    --publish "${HOST_PORT}:80" \
    --env "NEXTCLOUD_ADMIN_USER=${ADMIN_USER}" \
    --env "NEXTCLOUD_ADMIN_PASSWORD=${ADMIN_PASSWORD}" \
    --env "SQLITE_DATABASE=nextcloud.db" \
    --env "NEXTCLOUD_DATA_DIR=/var/www/html/data" \
    --volume "${VOLUME_NAME}:/var/www/html" \
    nextcloud:30-apache >/dev/null

echo "Waiting for Nextcloud..."
for _ in {1..30}; do
    if curl --fail --silent "http://localhost:${HOST_PORT}/status.php" | grep -q '"installed":true'; then
        echo "Nextcloud is ready."
        echo "Web: http://localhost:${HOST_PORT}"
        echo "Username: ${ADMIN_USER}"
        exit 0
    fi
    sleep 1
done

echo "Nextcloud did not become ready."
exit 1
