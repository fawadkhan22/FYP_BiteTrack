const Student = require('../models/Student');

exports.loginWithRFID = async (req, res) => {
  const { rfid } = req.body;

  if (!rfid) {
    return res.status(400).json({ message: 'RFID is required' });
  }

  try {
    const student = await Student.findOne({ rfid });

    if (!student) {
      return res.status(404).json({ message: 'Student not found' });
    }

    return res.status(200).json({
      message: 'Login successful',
      student: {
        id: student._id,
        name: student.name,
        balance: student.balance,
        parentId: student.parentId
      }
    });
  } catch (err) {
    console.error('RFID login error:', err);
    res.status(500).json({ message: 'Server error' });
  }
};


// Function to fetch student data by studentId
exports.getStudentData = async (req, res) => {
  const { id } = req.params;

  try {
    const student = await Student.findById(id);

    if (!student) {
      return res.status(404).json({ message: 'Student not found' });
    }

    return res.status(200).json({
      student: {
        id: student._id,
        name: student.name,
        rfid: student.rfid,
        parentId: student.parentId,
        balance: student.balance,
      },
    });
  } catch (err) {
    console.error('Get student data error:', err);
    res.status(500).json({ message: 'Server error' });
  }
};


// Add new student
exports.addStudent = async (req, res) => {
  const { name, rfid, parentId, balance } = req.body;

  if (!name || !rfid) {
    return res.status(400).json({ message: 'Name and RFID are required' });
  }

  try {
    // Check for duplicate RFID
    const existingStudent = await Student.findOne({ rfid });
    if (existingStudent) {
      return res.status(409).json({ message: 'RFID already exists' });
    }

    const newStudent = new Student({
      name,
      rfid,
      parentId: parentId || null,
      balance: balance || 0,
    });

    await newStudent.save();

    res.status(201).json({
      message: 'Student added successfully',
      student: {
        id: newStudent._id,
        name: newStudent.name,
        rfid: newStudent.rfid,
        parentId: newStudent.parentId,
        balance: newStudent.balance,
      },
    });
  } catch (err) {
    console.error('Add student error:', err);
    res.status(500).json({ message: 'Server error' });
  }
};

