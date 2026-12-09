# Experiment 5: MongoDB Filtering, Projection, Indexing, and Aggregation

## Aim

Use MongoDB queries for efficient filtering, projection, indexing, and
aggregation-based data analysis.

## Run

Start MongoDB using Experiment 4:

```bash
cd ../Experiment-04-MongoDB-CRUD
./setup.sh

cd ../Experiment-05-MongoDB-Queries
docker cp queries.js datalab-mongo:/tmp/queries.js
docker exec datalab-mongo mongosh /tmp/queries.js
```

## Operations Demonstrated

| Operation | Example |
|---|---|
| Filtering | category and price conditions |
| Projection | selected fields without `_id` |
| Sorting | descending stock |
| Indexing | compound index and unique SKU index |
| Aggregation | `$match`, `$group`, `$project`, `$sort`, `$avg`, `$sum` |

## Result

The inventory collection demonstrates query optimization with indexes and
category-level stock and price summaries using aggregation pipelines.
