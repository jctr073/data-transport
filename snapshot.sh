#!/usr/bin/env bash
# Refresh db/init/01-pagila.sql.gz from the running source container.
set -euo pipefail
cd "$(dirname "$0")"

CONTAINER="${1:-pagila-postgres}"

docker exec "$CONTAINER" pg_dump -U postgres -d pagila | gzip > db/init/01-pagila.sql.gz
echo "Snapshot written: $(ls -lh db/init/01-pagila.sql.gz | awk '{print $5}')"
