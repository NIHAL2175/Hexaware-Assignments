use("retail_inventory");

db.createCollection("reviews", {
  validator: {
    $jsonSchema: {
      bsonType: "object",
      required: ["productSku", "customerEmail", "rating", "reviewDate"],
      properties: {
        productSku: { bsonType: "string", minLength: 1 },
        customerEmail: { bsonType: "string", minLength: 5 },
        rating: { bsonType: "int", minimum: 1, maximum: 5 },
        reviewText: { bsonType: ["string", "null"] },
        reviewDate: { bsonType: "date" }
      }
    }
  },
  validationLevel: "strict",
  validationAction: "error"
});

db.reviews.insertMany([
  { productSku: "EL-001", customerEmail: "aarav@example.com", rating: NumberInt(5), reviewText: "Works smoothly.", reviewDate: ISODate("2026-12-01") },
  { productSku: "HK-001", customerEmail: "ananya@example.com", rating: NumberInt(4), reviewText: "Good quality.", reviewDate: ISODate("2026-12-02") },
  { productSku: "BK-001", customerEmail: "kavin@example.com", rating: NumberInt(5), reviewText: "Easy to understand.", reviewDate: ISODate("2026-12-03") },
  { productSku: "SP-001", customerEmail: "meera@example.com", rating: NumberInt(4), reviewText: "Good grip.", reviewDate: ISODate("2026-12-04") },
  { productSku: "BE-001", customerEmail: "rohan@example.com", rating: NumberInt(3), reviewText: "Average packaging.", reviewDate: ISODate("2026-12-05") },
  { productSku: "TY-001", customerEmail: "sneha@example.com", rating: NumberInt(5), reviewText: "Very engaging.", reviewDate: ISODate("2026-12-06") },
  { productSku: "FA-001", customerEmail: "vikram@example.com", rating: NumberInt(4), reviewText: "Comfortable fabric.", reviewDate: ISODate("2026-12-07") },
  { productSku: "GR-001", customerEmail: "diya@example.com", rating: NumberInt(5), reviewText: "Good value.", reviewDate: ISODate("2026-12-08") },
  { productSku: "AT-001", customerEmail: "rahul@example.com", rating: NumberInt(4), reviewText: "Holds the phone well.", reviewDate: ISODate("2026-12-09") },
  { productSku: "OF-001", customerEmail: "priya@example.com", rating: NumberInt(5), reviewText: "Useful notebooks.", reviewDate: ISODate("2026-12-10") }
]);


db.reviews.find({ rating: { $gte: 4 } }).sort({ reviewDate: -1 });
db.reviews.find({ productSku: "EL-001" });


db.reviews.updateOne(
  { productSku: "EL-001", customerEmail: "aarav@example.com" },
  { $set: { reviewText: "Works smoothly and is comfortable." } }
);


db.reviews.deleteOne({ productSku: "OF-001", customerEmail: "priya@example.com" });
