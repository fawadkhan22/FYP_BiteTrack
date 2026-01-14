const express = require('express');
const router = express.Router();
const FoodItem = require('../models/FoodItem');

// GET all food items
router.get('/food-items', async (req, res) => {
  try {
    const items = await FoodItem.find();
    res.json(items);
  } catch (err) {
    res.status(500).json({ message: 'Server error fetching food items' });
  }
});

// PATCH - Update stock or points
router.patch('/food-items/:id', async (req, res) => {
  try {
    const { stock, points } = req.body;
    const update = {};

    if (stock !== undefined) update.stock = stock;
    if (points !== undefined) update.points = points;

    const updatedItem = await FoodItem.findByIdAndUpdate(
      req.params.id,
      { $set: update },
      { new: true }
    );

    if (!updatedItem) {
      return res.status(404).json({ message: 'Food item not found' });
    }

    res.json({ success: true, item: updatedItem });
  } catch (err) {
    res.status(500).json({ message: 'Server error updating item', error: err.message });
  }
});

// DELETE - Delete food item
router.delete('/food-items/:id', async (req, res) => {
  try {
    const deletedItem = await FoodItem.findByIdAndDelete(req.params.id);
    if (!deletedItem) {
      return res.status(404).json({ message: 'Food item not found' });
    }

    res.json({ success: true, message: 'Item deleted successfully' });
  } catch (err) {
    res.status(500).json({ message: 'Server error deleting item', error: err.message });
  }
});

module.exports = router;
