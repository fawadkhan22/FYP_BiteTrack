const express = require('express');
const router = express.Router();
const { signup, login, getChildren, getLowBalanceAlerts, getRestrictedItems, addRestriction, removeRestriction, addMultipleRestrictions, removeMultipleRestrictions, getUnrestrictedFoodItems } = require('../controllers/parentController');

router.post('/signup', signup);
router.post('/login', login);


// ✅ New Route to get all children (students) by parent ID
router.get('/:parentId/students', getChildren);

// Route to get students with low balance for a parent
router.get('/:parentId/low-balance-alerts', getLowBalanceAlerts);

// Get restricted food items for a student
router.get('/:parentId/:studentId/restrictions', getRestrictedItems);

// Add a restricted food item
router.post('/:parentId/:studentId/restrict', addRestriction);

// routes/parentRoutes.js
router.delete('/:parentId/:studentId/restrict/:foodItemId', removeRestriction);

router.post('/:parentId/:studentId/restrict-multiple', addMultipleRestrictions);
router.delete('/:parentId/:studentId/unrestrict-multiple', removeMultipleRestrictions);

router.get('/:parentId/:studentId/unrestricted', getUnrestrictedFoodItems);

module.exports = router;
