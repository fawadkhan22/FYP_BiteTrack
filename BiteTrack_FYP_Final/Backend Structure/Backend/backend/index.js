const express = require('express');
const mongoose = require('mongoose');
const dotenv = require('dotenv');
const cors = require('cors');
const morgan = require('morgan');
const errorHandler = require('./middlewares/errorHandler');
const foodItemRoutes = require('./routes/foodItems');
const adminRoutes = require('./routes/adminRoutes');
const orderRoutes = require('./routes/orderRoutes');
const reportRoutes = require('./routes/reportRoutes'); 



dotenv.config();

const app = express();

// Middleware
app.use(express.json()); // To parse JSON request bodies
app.use(cors());         // Enable CORS for frontend
app.use(morgan('dev'));  // Logger
app.use('/api', foodItemRoutes);
app.use(errorHandler);


// Test Route
app.get('/', (req, res) => {
  res.send("BiteTrack API is running.");
});

// TODO: Import and use routes here
// Example: app.use('/api/students', require('./routes/studentRoutes'))
app.use('/api/students', require('./routes/studentRoutes'));
app.use('/api/parents', require('./routes/parentRoutes'));
app.use('/api/admin', require('./routes/adminRoutes'));
app.use('/api/orders', orderRoutes);
app.use('/api/reports', reportRoutes);


// MongoDB Connection
mongoose.connect(process.env.MONGO_URI, {
  useNewUrlParser: true,
  useUnifiedTopology: true,
})
.then(() => console.log('MongoDB connected successfully!'))
.catch((err) => console.error('MongoDB connection error:', err));

// Start Server
const PORT = process.env.PORT || 3000;
app.listen(PORT, () => {
  console.log(`Server started on http://localhost:${PORT}`);
});
