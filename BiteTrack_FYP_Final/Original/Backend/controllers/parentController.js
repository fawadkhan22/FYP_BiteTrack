const Parent = require('../models/Parent');
const bcrypt = require('bcryptjs');
const jwt = require('jsonwebtoken');
const FoodItem = require('../models/FoodItem');


// exports.signup = async (req, res) => {
//   const { name, email, password } = req.body;

//   try {
//     const existing = await Parent.findOne({ email });
//     if (existing) return res.status(400).json({ message: 'Email already in use' });

//     const hashedPassword = await bcrypt.hash(password, 10);
//     const parent = new Parent({ name, email, password: hashedPassword });

//     await parent.save();

//     res.status(201).json({ message: 'Signup successful', parentId: parent._id });
//   } catch (error) {
//     res.status(500).json({ message: 'Server error', error });
//   }
// };

exports.signup = async (req, res) => {
  const { name, email, password } = req.body;

  // Strong password pattern: 
  const strongPasswordRegex = /^(?=.*[a-z])(?=.*[A-Z])(?=.*\d)(?=.*[@$!%*#?&^_-])[A-Za-z\d@$!%*#?&^_-]{8,}$/;

  if (!strongPasswordRegex.test(password)) {
    return res.status(400).json({
      message:
        'Password must be at least 8 characters long and include uppercase, lowercase, number, and special character.',
    });
  }

  try {
    const existing = await Parent.findOne({ email });
    if (existing) return res.status(400).json({ message: 'Email already in use' });

    const hashedPassword = await bcrypt.hash(password, 10);
    const parent = new Parent({ name, email, password: hashedPassword });

    await parent.save();

    res.status(201).json({ message: 'Signup successful', parentId: parent._id });
  } catch (error) {
    res.status(500).json({ message: 'Server error', error });
  }
};


exports.login = async (req, res) => {
  const { email, password } = req.body;

  try {
    const parent = await Parent.findOne({ email });
    if (!parent) return res.status(404).json({ message: 'Parent not found' });

    const isMatch = await bcrypt.compare(password, parent.password);
    if (!isMatch) return res.status(400).json({ message: 'Invalid credentials' });

    const token = jwt.sign({ id: parent._id, role: 'parent' }, process.env.JWT_SECRET, {
      expiresIn: '7d',
    });

    res.status(200).json({ token, parent });
  } catch (error) {
    res.status(500).json({ message: 'Server error', error });
  }
};

const Student = require('../models/Student'); // Make sure to import Student model

exports.getChildren = async (req, res) => {
  const { parentId } = req.params;

  try {
    const students = await Student.find({ parentId });

    if (!students || students.length === 0) {
      return res.status(404).json({ message: 'No students found for this parent' });
    }

    res.status(200).json({ students });
  } catch (error) {
    console.error('Error fetching children:', error);
    res.status(500).json({ message: 'Server error', error });
  }
};


const LOW_BALANCE_THRESHOLD = 50; // You can also make this configurable

exports.getLowBalanceAlerts = async (req, res) => {
  try {
    const parentId = req.params.parentId;

    const lowBalanceStudents = await Student.find({
      parentId,
      balance: { $lt: LOW_BALANCE_THRESHOLD }
    });

    res.status(200).json({ students: lowBalanceStudents });
  } catch (error) {
    console.error('Error fetching low balance alerts:', error);
    res.status(500).json({ error: 'Internal server error' });
  }
};



// GET /api/parents/:parentId/:studentId/restrictions
exports.getRestrictedItems = async (req, res) => {
  const { parentId, studentId } = req.params;

  try {
    const student = await Student.findOne({ _id: studentId, parentId }).populate('restrictedItems');

    if (!student) {
      return res.status(404).json({ message: 'Student not found' });
    }

    return res.status(200).json({ restrictedItems: student.restrictedItems });
  } catch (error) {
    console.error('Error fetching restricted items:', error);
    return res.status(500).json({ message: 'Server error' });
  }
};

// POST /api/parents/:parentId/:studentId/restrict
exports.addRestriction = async (req, res) => {
  const { parentId, studentId } = req.params;
  const { foodItemId } = req.body;

  try {
    const student = await Student.findOne({ _id: studentId, parentId });

    if (!student) {
      return res.status(404).json({ message: 'Student not found' });
    }

    if (student.restrictedItems.includes(foodItemId)) {
      return res.status(400).json({ message: 'Item already restricted' });
    }

    student.restrictedItems.push(foodItemId);
    await student.save();

    return res.status(200).json({ message: 'Food item restricted successfully' });
  } catch (error) {
    console.error('Error adding restriction:', error);
    return res.status(500).json({ message: 'Server error' });
  }
};



// controllers/parentController.js

exports.removeRestriction = async (req, res) => {
  const { parentId, studentId, foodItemId } = req.params;

  try {
    // Find the student and ensure they belong to the parent
    const student = await Student.findOne({ _id: studentId, parentId });

    if (!student) {
      return res.status(404).json({ message: 'Student not found or unauthorized' });
    }

    // Remove the food item ID from restrictedItems
    if (!student.restrictedItems || !student.restrictedItems.includes(foodItemId)) {
      return res.status(400).json({ message: 'Item not in restriction list' });
    }

    student.restrictedItems = student.restrictedItems.filter(
      (item) => item.toString() !== foodItemId
    );

    await student.save();

    res.status(200).json({ message: 'Food item restriction removed successfully' });
  } catch (error) {
    console.error('Error removing restriction:', error);
    res.status(500).json({ message: 'Internal server error' });
  }
};


exports.addMultipleRestrictions = async (req, res) => {
  const { parentId, studentId } = req.params;
  const { foodItemIds } = req.body; // should be an array

  try {
    const student = await Student.findOne({ _id: studentId, parentId });

    if (!student) {
      return res.status(404).json({ message: 'Student not found' });
    }

    const currentRestrictions = student.restrictedItems.map(item => item.toString());
    const newRestrictions = foodItemIds.filter(id => !currentRestrictions.includes(id));

    student.restrictedItems.push(...newRestrictions);
    student.restrictedItems = [...new Set(student.restrictedItems.map(id => id.toString()))];

    await student.save();

    return res.status(200).json({ message: 'Multiple food items restricted successfully' });
  } catch (error) {
    console.error('Error restricting multiple items:', error);
    return res.status(500).json({ message: 'Server error' });
  }
};


exports.removeMultipleRestrictions = async (req, res) => {
  const { parentId, studentId } = req.params;
  const { foodItemIds } = req.body; // should be an array

  try {
    const student = await Student.findOne({ _id: studentId, parentId });

    if (!student) {
      return res.status(404).json({ message: 'Student not found' });
    }

    student.restrictedItems = student.restrictedItems.filter(
      id => !foodItemIds.includes(id.toString())
    );

    await student.save();

    return res.status(200).json({ message: 'Multiple food item restrictions removed successfully' });
  } catch (error) {
    console.error('Error unrestricting multiple items:', error);
    return res.status(500).json({ message: 'Server error' });
  }
};

exports.getUnrestrictedFoodItems = async (req, res) => {
  try {
    const { parentId, studentId } = req.params;

    if (!parentId || !studentId) {
      return res.status(400).json({ message: 'Missing parentId or studentId' });
    }

    const student = await Student.findById(studentId).populate('restrictedItems');
    if (!student) {
      return res.status(404).json({ message: 'Student not found' });
    }

    const allFoodItems = await FoodItem.find({});
    const restrictedItemIds = student.restrictedItems.map(item => item._id.toString());

    const unrestrictedItems = allFoodItems.filter(item => !restrictedItemIds.includes(item._id.toString()));

    res.status(200).json({ unrestrictedItems });
  } catch (error) {
    console.error('Error getting unrestricted food items:', error);
    res.status(500).json({ message: 'Server error', error: error.message });
  }
};
