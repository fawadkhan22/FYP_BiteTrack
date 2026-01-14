const express = require('express');
const mongoose = require('mongoose');
const bodyParser = require('body-parser');
const bcrypt = require('bcrypt');
const jwt = require('jsonwebtoken');
const cors = require('cors');

const app = express();
const PORT = 5000;
const SECRET_KEY = "your_secret_key";

// Middleware
app.use(cors());
app.use(bodyParser.json());

const authenticateStudentByRFID = async (rfid) => {
    try {
        const student = await Student.findOne({ rfidNumber: rfid }).populate('parentID');
        if (!student) {
            return { success: false, message: 'Student not found.' };
        }
        return { success: true, message: 'Authentication successful.', student };
    } catch (error) {
        throw new Error('Error authenticating student.');
    }
};

// MongoDB Connection
mongoose.connect('mongodb://localhost:27017/', { useNewUrlParser: true, useUnifiedTopology: true })
    .then(() => console.log('MongoDB connected'))
    .catch(err => console.error(err));

// User Schema
const userSchema = new mongoose.Schema({
    username: { type: String, required: true, unique: true },
    email: { type: String, required: true, unique: true },
    password: { type: String, required: true }
});

const User = mongoose.model('User', userSchema);

// Define the Student schema
const studentSchema = new mongoose.Schema({
    name: { type: String, required: true },
    rfidNumber: { type: String, required: true, unique: true },
    rollNumber: { type: String, required: true, unique: true },
    parentID: { type: mongoose.Schema.Types.ObjectId, ref: 'User', required: true }
});

const Student = mongoose.model('Student', studentSchema);

// Define the Student schema
const orderSchema = new mongoose.Schema({
    studentID: { type: mongoose.Schema.Types.ObjectId, ref: 'Student', required: true },
    items: [{ name: String, price: Number, quantity: Number }],
    totalPrice: { type: Number, required: true },
    timestamp: { type: Date, default: Date.now }
});

const Order = mongoose.model('Order', orderSchema);


// Routes
app.post('/signup', async (req, res) => {
    const { username, email, password } = req.body;

    try {
        const hashedPassword = await bcrypt.hash(password, 10);
        const user = new User({ username, email, password: hashedPassword });
        await user.save();
        res.status(201).json({ message: "User registered successfully!" });
    } catch (error) {
        res.status(400).json({ error: "User registration failed" });
    }
});

app.post('/login', async (req, res) => {
    const { username, password } = req.body;

    try {
        const user = await User.findOne({ username });
        if (!user) return res.status(404).json({ error: "User not found" });

        const isPasswordValid = await bcrypt.compare(password, user.password);
        if (!isPasswordValid) return res.status(401).json({ error: "Invalid credentials" });

        const token = jwt.sign({ id: user._id }, SECRET_KEY, { expiresIn: '1h' });
        res.status(200).json({ message: "Login successful", token });
    } catch (error) {
        res.status(500).json({ error: "Internal server error" });
    }
});

// Route to authenticate student by RFID
app.get('/login/:rfid', async (req, res) => {
    const { rfid } = req.params; // Extract RFID from the route parameter

    try {
        // Call the function to authenticate the student
        const result = await authenticateStudentByRFID(rfid);

        if (result.success) {
            res.status(200).json({
                success: true,
                message: result.message,
                student: result.student, // Send the student object
            });
        } else {
            res.status(404).json({
                success: false,
                message: result.message,
            });
        }
    } catch (error) {
        res.status(500).json({
            success: false,
            message: 'Internal Server Error.',
            error: error.message,
        });
    }
});

app.post('/orders', async (req, res) => {
    const { studentID, items, totalPrice } = req.body;

    try {
        const order = new Order({ studentID, items, totalPrice });
        await order.save();
        res.status(201).json({ success: true, message: 'Order placed successfully!', order });
    } catch (error) {
        res.status(500).json({ success: false, message: 'Failed to place order.', error: error.message });
    }
});

// app.get('/orders', async (req, res) => {
//     try {
//       // Fetch all orders and return only the totalPrice
//       const orders = await Order.find({}, 'totalPrice');  // Select only the totalPrice field
//       res.status(200).json(orders);  // Send the response containing only the totalPrice of each order
//     } catch (error) {
//       res.status(500).json({ success: false, message: 'Failed to fetch orders', error: error.message });
//     }
//   });
  

app.get('/orders', async (req, res) => {
    try {
      // Fetch all orders with items and totalPrice
      const orders = await Order.find({}, 'items totalPrice');  // Include items and totalPrice fields
      
      // Ensure that each order has a valid totalPrice and items array
      const sanitizedOrders = orders.map(order => {
        return {
          totalPrice: order.totalPrice || 0,  // Default to 0 if totalPrice is missing or null
          items: order.items || []  // Default to empty array if items is missing or null
        };
      });
  
      res.status(200).json(sanitizedOrders);  // Send the response containing both items and totalPrice of each order
    } catch (error) {
      res.status(500).json({ success: false, message: 'Failed to fetch orders', error: error.message });
    }
  });
  

app.listen(PORT, () => {
    console.log(`Server running on http://localhost:${PORT}`);
});
