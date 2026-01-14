// studentRoutes.js
const express = require('express');
const router = express.Router();
const studentController = require('../controllers/studentController');

// Existing login route
router.post('/login-rfid', studentController.loginWithRFID);

// New route to get student data by ID
router.get('/:id', studentController.getStudentData); // <-- This is the new route

// POST /api/students/add
router.post('/add', studentController.addStudent);




module.exports = router;
