// Experiment 5: MongoDB filtering, projection, indexing, and aggregation

const db = db.getSiblingDB("datalab");
db.inventory.drop();
const inventory = db.inventory;

inventory.insertMany([
    { sku: "A-101", name: "Laptop", category: "Electronics", price: 60000, stock: 12, rating: 4.5 },
    { sku: "A-102", name: "Mouse", category: "Accessories", price: 800, stock: 40, rating: 4.2 },
    { sku: "A-103", name: "Keyboard", category: "Accessories", price: 2500, stock: 25, rating: 4.0 },
    { sku: "A-104", name: "Monitor", category: "Electronics", price: 15000, stock: 8, rating: 4.7 },
    { sku: "A-105", name: "Webcam", category: "Electronics", price: 3500, stock: 0, rating: 3.8 }
]);

print("Filtering:");
printjson(inventory.find(
    { category: "Electronics", price: { $gte: 3000 } },
    { _id: 0, name: 1, price: 1 }
).toArray());

print("Projection:");
printjson(inventory.find(
    {},
    { _id: 0, name: 1, stock: 1 }
).sort({ stock: -1 }).toArray());

inventory.createIndex({ category: 1, price: -1 });
inventory.createIndex({ sku: 1 }, { unique: true });

print("Indexes:");
printjson(inventory.getIndexes());

print("Aggregation - category summary:");
printjson(inventory.aggregate([
    {
        $group: {
            _id: "$category",
            average_price: { $avg: "$price" },
            total_stock: { $sum: "$stock" },
            products: { $sum: 1 }
        }
    },
    { $sort: { average_price: -1 } }
]).toArray());

print("Aggregation - out-of-stock products:");
printjson(inventory.aggregate([
    { $match: { stock: 0 } },
    { $project: { _id: 0, name: 1, sku: 1 } }
]).toArray());
