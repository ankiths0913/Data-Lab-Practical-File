# Experiment 4: MongoDB Installation, Collections, Documents, and CRUD

## Aim

Install and configure MongoDB, create a collection and documents, and perform
Create, Read, Update, and Delete operations.

## Setup

```bash
chmod +x setup.sh
./setup.sh
```

The setup script starts MongoDB 7 in Docker and persists data in
`datalab-mongo-data`.

## Execute CRUD Operations

```bash
docker cp crud.js datalab-mongo:/tmp/crud.js
docker exec datalab-mongo mongosh /tmp/crud.js
```

Interactive shell:

```bash
docker exec -it datalab-mongo mongosh
```

## CRUD Mapping

| Operation | MongoDB methods |
|---|---|
| Create | `insertMany()` |
| Read | `find()`, `findOne()` |
| Update | `updateOne()`, `$set` |
| Delete | `deleteOne()` |

## Cleanup

```bash
docker rm -f datalab-mongo
docker volume rm datalab-mongo-data
```

## Result

The `datalab.products` collection was created, populated, queried, updated,
and deleted through MongoDB CRUD operations.
