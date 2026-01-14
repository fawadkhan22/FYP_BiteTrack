const express = require('express');
const router = express.Router();
const { placeOrder, getOrdersByStudent, getAllOrders } = require('../controllers/orderController');

// POST /api/orders/place
router.post('/place', placeOrder);

// GET /api/orders/student/:studentId
router.get('/student/:studentId', getOrdersByStudent);

// ✅ GET /api/orders (Admin)
router.get('/all', getAllOrders);

module.exports = router;
