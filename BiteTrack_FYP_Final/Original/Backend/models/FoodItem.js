const mongoose = require('mongoose');

const foodItemSchema = new mongoose.Schema({
  name: { type: String, required: true },
  points: { type: Number, required: true }, // cost in points
  stock: { type: Number, required: true },
}, { timestamps: true });

module.exports = mongoose.model('FoodItem', foodItemSchema);
