# data-transport

A portable snapshot of the `pagila_site` PostgreSQL database. Clone this repo
on any machine with Docker and you get the exact same database back.

## Spin it up

```bash
git clone https://github.com/jctr073/data-transport.git
cd data-transport
docker compose up -d
```

That's it. On first start, the Postgres image automatically restores
`db/init/01-pagila.sql.gz` (schema + data) into a fresh `pagila` database.

Connect with:

```bash
psql postgresql://postgres:postgres@localhost:5432/pagila
```

If port 5432 is taken on your machine, pick another one:

```bash
PAGILA_PORT=5439 docker compose up -d
```

## Re-seed from scratch

The restore only runs when the data volume is empty. To wipe and reload:

```bash
docker compose down -v && docker compose up -d
```

## Update the snapshot

To capture the current state of the source database (the `pagila-postgres`
container from `pagila_site`) into this repo:

```bash
./snapshot.sh          # re-dumps into db/init/01-pagila.sql.gz
git commit -am "chore: refresh pagila snapshot"
git push
```

## Contents

- `docker-compose.yml` — Postgres 18 (alpine) with auto-restore wired up
- `db/init/01-pagila.sql.gz` — gzipped `pg_dump` of the pagila database
  (all 23 tables, including migration state in `pgmigrations`)
- `snapshot.sh` — refreshes the dump from the running source container

Credentials are the stock dev defaults (`postgres`/`postgres`) — this is
public sample data, not a production setup.
