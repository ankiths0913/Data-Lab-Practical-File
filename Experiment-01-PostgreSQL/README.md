# Experiment 1: Installation and Configuration of PostgreSQL and Basic SQL

## Aim

Install and configure PostgreSQL, create a database and table, and execute basic SQL
commands for inserting, retrieving, updating, and deleting records.

## Tools

- Docker
- PostgreSQL 16
- `psql`

## Setup

Run the setup script:

```bash
chmod +x setup.sh
./setup.sh
```

The script starts a PostgreSQL container on host port `54329` with:

- Database: `datalab`
- Username: `datalab`
- Password: `datalab`

To use another host port or password:

```bash
HOST_PORT=54330 POSTGRES_PASSWORD=datalab123 ./setup.sh
```

## Run the SQL File

Copy the SQL file into the container and execute it with `psql`:

```bash
docker cp basic_sql.sql datalab-postgres:/tmp/basic_sql.sql
docker exec -it datalab-postgres \
  psql -U datalab -d datalab -f /tmp/basic_sql.sql
```

Alternative interactive connection:

```bash
docker exec -it datalab-postgres psql -U datalab -d datalab
```

## Basic Operations

| SQL operation | Purpose |
|---|---|
| `CREATE TABLE` | Creates the `students` table |
| `INSERT INTO` | Inserts student records |
| `SELECT` | Retrieves all or filtered records |
| `UPDATE` | Changes an existing record |
| `DELETE` | Removes a record |

## Cleanup

```bash
docker rm -f datalab-postgres
docker volume rm datalab-postgres-data
```

## Result

The PostgreSQL server was configured successfully and basic DDL and DML commands
were executed on a `students` table.
