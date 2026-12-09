#!/usr/bin/env bash
set -euo pipefail

CONTAINER_NAME="datalab-mongo"
VOLUME_NAME="datalab-mongo-data"
HOST_PORT="${HOST_PORT:-27017}"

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
    --publish "${HOST_PORT}:27017" \
    --volume "${VOLUME_NAME}:/data/db" \
    mongo:7 >/dev/null

echo "Waiting for MongoDB..."
for _ in {1..30}; do
    if docker exec "$CONTAINER_NAME" mongosh --quiet --eval 'db.runCommand({ping: 1}).ok' 2>/dev/null | grep -qx '1'; then
        echo "MongoDB is ready."
        echo "Host: localhost"
        echo "Port: ${HOST_PORT}"
        exit 0
    fi
    sleep 1
done

echo "MongoDB did not become ready."
exit 1
