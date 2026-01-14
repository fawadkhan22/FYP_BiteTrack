const Admin = require('../models/Admin');
const Parent = require('../models/Parent'); // Assuming you have this model
const bcrypt = require('bcryptjs');
const jwt = require('jsonwebtoken');

const Student = require('../models/Student');




exports.signup = async (req, res) => {
  const { name, email, password } = req.body;

  try {
    // Check if admin already exists
    const existingAdmin = await Admin.findOne({ email });
    if (existingAdmin) {
      return res.status(400).json({ message: 'Admin already exists' });
    }

    // Hash password
    const hashedPassword = await bcrypt.hash(password, 10);

    // Create new admin
    const admin = new Admin({ name, email, password: hashedPassword });
    await admin.save();

    // Create JWT token
    const token = jwt.sign(
      { id: admin._id, role: 'admin' },
      process.env.JWT_SECRET,
      { expiresIn: '1h' }
    );

    res.status(201).json({
      message: 'Admin registered successfully',
      admin: { _id: admin._id, name: admin.name, email: admin.email },
      token,
    });
  } catch (err) {
    res.status(500).json({ message: 'Server error', error: err.message });
  }
};

exports.login = async (req, res) => {
  const { email, password } = req.body;

  try {
    const admin = await Admin.findOne({ email });
    if (!admin) {
      return res.status(400).json({ message: 'Invalid credentials' });
    }

    const isMatch = await bcrypt.compare(password, admin.password);
    if (!isMatch) {
      return res.status(400).json({ message: 'Invalid credentials' });
    }

    const token = jwt.sign(
      { id: admin._id, role: 'admin' },
      process.env.JWT_SECRET,
      { expiresIn: '1h' }
    );

    res.status(200).json({
      token,
      admin: { _id: admin._id, name: admin.name, email: admin.email },
    });
  } catch (err) {
    res.status(500).json({ message: 'Server error', error: err.message });
  }
};

exports.getAllParents = async (req, res) => {
  try {
    const parents = await Parent.find({}, '-password -__v');
    res.status(200).json(parents);
  } catch (err) {
    res.status(500).json({ message: 'Server error', error: err.message });
  }
};

exports.topUpStudentBalance = async (req, res) => {
  try {
    const { studentId } = req.params;
    const { amount } = req.body;

    console.log('Received top-up request for student:', studentId);
    console.log('Top-up amount:', amount);

    if (!amount || typeof amount !== 'number' || amount <= 0) {
      console.log('❌ Invalid top-up amount');
      return res.status(400).json({ message: 'Invalid top-up amount' });
    }

    const student = await Student.findById(studentId);
    if (!student) {
      console.log('❌ Student not found');
      return res.status(404).json({ message: 'Student not found' });
    }

    student.balance += amount;
    await student.save();

    console.log('✅ Balance updated to:', student.balance);

    res.json({
      message: 'Balance topped up successfully',
      newBalance: student.balance,
    });
  } catch (error) {
    console.error('❌ Top-up error:', error);
    res.status(500).json({ message: 'Server error during top-up' });
  }
};



// Delete parent and their children
exports.deleteParent = async (req, res) => {
  const { parentId } = req.params;

  try {
    const parent = await Parent.findById(parentId);
    if (!parent) {
      return res.status(404).json({ message: 'Parent not found' });
    }

    // Delete associated students
    await Student.deleteMany({ parentId });

    // Delete the parent
    await Parent.findByIdAndDelete(parentId);

    res.status(200).json({ message: 'Parent and associated students deleted' });
  } catch (err) {
    console.error('Error deleting parent:', err);
    res.status(500).json({ message: 'Server error' });
  }
};
