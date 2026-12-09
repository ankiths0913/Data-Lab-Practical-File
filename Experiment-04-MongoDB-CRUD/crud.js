// Experiment 4: MongoDB CRUD operations

const db = db.getSiblingDB("datalab");
db.products.drop();

const products = db.products;

// Create documents
products.insertMany([
    { product_id: "P-101", name: "Laptop", category: "Electronics", price: 60000, stock: 12 },
    { product_id: "P-102", name: "Mouse", category: "Accessories", price: 800, stock: 40 },
    { product_id: "P-103", name: "Keyboard", category: "Accessories", price: 2500, stock: 25 }
]);

print("CREATE:");
printjson(products.find({}, { _id: 0 }).toArray());

// Read documents
print("READ electronics:");
printjson(products.find({ category: "Electronics" }, { _id: 0 }).toArray());

// Update one document
products.updateOne(
    { product_id: "P-102" },
    { $set: { price: 850, stock: 35 } }
);

print("UPDATE:");
printjson(products.findOne({ product_id: "P-102" }, { _id: 0 }));

// Delete one document
products.deleteOne({ product_id: "P-103" });

print("DELETE result:");
printjson(products.find({}, { _id: 0 }).toArray());
