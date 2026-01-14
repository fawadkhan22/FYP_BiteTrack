// routes/reportRoutes.js
const express = require('express');
const router = express.Router();
const Order = require('../models/Order');
const FoodItem = require('../models/FoodItem');
const Student = require('../models/Student');
const mongoose = require('mongoose');

// 1. Summary Report
router.get('/summary', async (req, res) => {
  try {
    const totalOrders = await Order.countDocuments();
    const totalPoints = await Order.aggregate([
      { $group: { _id: null, totalPoints: { $sum: '$totalPoints' } } },
    ]);
    const totalItems = await Order.aggregate([
      { $unwind: '$items' },
      { $group: { _id: null, totalQuantity: { $sum: '$items.quantity' } } },
    ]);

    res.json({
      totalOrders,
      totalPoints: totalPoints[0]?.totalPoints || 0,
      totalItemsSold: totalItems[0]?.totalQuantity || 0,
    });
  } catch (err) {
    res.status(500).json({ message: 'Error generating summary report' });
  }
});

// 2. Top Selling Items
router.get('/top-items', async (req, res) => {
  try {
    const topItems = await Order.aggregate([
      { $unwind: '$items' },
      {
        $group: {
          _id: '$items.foodItemId',
          totalQuantity: { $sum: '$items.quantity' },
        },
      },
      {
        $lookup: {
          from: 'fooditems',
          localField: '_id',
          foreignField: '_id',
          as: 'foodItem',
        },
      },
      { $unwind: '$foodItem' },
      { $sort: { totalQuantity: -1 } },
      { $limit: 5 },
    ]);

    res.json(topItems);
  } catch (err) {
    res.status(500).json({ message: 'Error fetching top selling items' });
  }
});

// 3. Most Active Students
router.get('/active-students', async (req, res) => {
  try {
    const activeStudents = await Order.aggregate([
      {
        $group: {
          _id: '$studentId',
          totalOrders: { $sum: 1 },
          totalPoints: { $sum: '$totalPoints' },
        },
      },
      {
        $lookup: {
          from: 'students',
          localField: '_id',
          foreignField: '_id',
          as: 'student',
        },
      },
      { $unwind: '$student' },
      { $sort: { totalOrders: -1 } },
      { $limit: 5 },
    ]);

    res.json(activeStudents);
  } catch (err) {
    res.status(500).json({ message: 'Error fetching active students' });
  }
});

// 4. Sales Over Time (Daily or Weekly)
router.get('/sales-over-time', async (req, res) => {
  const period = req.query.period || 'daily';
  const groupFormat =
    period === 'weekly'
      ? { $isoWeek: '$createdAt' }
      : { $dateToString: { format: '%Y-%m-%d', date: '$createdAt' } };

  try {
    const result = await Order.aggregate([
      {
        $group: {
          _id: groupFormat,
          totalOrders: { $sum: 1 },
          totalPoints: { $sum: '$totalPoints' },
        },
      },
      { $sort: { _id: 1 } },
    ]);

    res.json(result);
  } catch (err) {
    res.status(500).json({ message: 'Error generating sales chart data' });
  }
});

// 5. Low Stock Items
router.get('/low-stock', async (req, res) => {
  try {
    const items = await FoodItem.find({ stock: { $lt: 5 } });
    res.json(items);
  } catch (err) {
    res.status(500).json({ message: 'Error fetching low stock items' });
  }
});

module.exports = router;
