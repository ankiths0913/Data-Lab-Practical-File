#!/usr/bin/env bash
set -euo pipefail

CONTAINER_NAME="datalab-postgres"
VOLUME_NAME="datalab-postgres-data"
HOST_PORT="${HOST_PORT:-54329}"
POSTGRES_PASSWORD="${POSTGRES_PASSWORD:-datalab}"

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
    --env POSTGRES_DB=datalab \
    --env POSTGRES_USER=datalab \
    --env POSTGRES_PASSWORD="$POSTGRES_PASSWORD" \
    --publish "${HOST_PORT}:5432" \
    --volume "${VOLUME_NAME}:/var/lib/postgresql" \
    postgres:16-alpine >/dev/null

echo "Waiting for PostgreSQL..."
for _ in {1..30}; do
    if docker exec "$CONTAINER_NAME" pg_isready -U datalab -d datalab >/dev/null 2>&1; then
        echo "PostgreSQL is ready."
        echo "Host: localhost"
        echo "Port: ${HOST_PORT}"
        echo "Database: datalab"
        echo "Username: datalab"
        exit 0
    fi
    sleep 1
done

echo "PostgreSQL did not become ready."
exit 1
