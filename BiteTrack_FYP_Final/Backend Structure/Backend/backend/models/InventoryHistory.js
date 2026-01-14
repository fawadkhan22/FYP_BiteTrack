const mongoose = require('mongoose');

const inventoryHistorySchema = new mongoose.Schema({
  foodItemId: { type: mongoose.Schema.Types.ObjectId, ref: 'FoodItem' },
  change: { type: Number }, // + for add, - for remove
  reason: { type: String },
  adminId: { type: mongoose.Schema.Types.ObjectId, ref: 'Admin' }, // optional
  timestamp: { type: Date, default: Date.now },
});

module.exports = mongoose.model('InventoryHistory', inventoryHistorySchema);
