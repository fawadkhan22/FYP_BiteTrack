const express = require('express');
const router = express.Router();
const adminController = require('../controllers/adminController');
//const adminAuth = require('../middlewares/adminAuth');

router.post('/signup', adminController.signup);
router.post('/login', adminController.login);

// Protected route (token required)
router.get('/parents', adminController.getAllParents);

// POST /api/admin/topup/:studentId
router.post('/topup/:studentId', adminController.topUpStudentBalance);

// DELETE /api/admin/delete-parent/:parentId
router.delete('/delete-parent/:parentId', adminController.deleteParent);


module.exports = router;
