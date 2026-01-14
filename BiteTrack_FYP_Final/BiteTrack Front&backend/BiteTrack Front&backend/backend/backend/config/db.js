// // const mongoose = require('mongoose');

// // mongoose.Promise = global.Promise;
// // const connection = mongoose.createConnection('mongodb://127.0.0.1:27017/MindEase').on('open',()=>{
// //     console.log('MongoDb connected');
// // }).on('error',()=>{
// //     console.log('MongoDb error');
// // });

// // module.exports = connection;


// // db.js

// const mongoose = require('mongoose');

// // MongoDB Connection URL
// const dbURI = 'mongodb://127.0.0.1:27017/MindEase';

// // Connect to MongoDB
// mongoose.connect(dbURI, {
//   useNewUrlParser: true,
//   useUnifiedTopology: true,
// })
//   .then(() => console.log('Connected to MongoDB successfully!'))
//   .catch((err) => console.error('MongoDB connection error:', err));

// // Export the mongoose instance
// module.exports = mongoose;
const mongoose = require('mongoose');

// MongoDB URI (replace with your connection string)
const mongoURI = 'mongodb://localhost:27017/';

// Connecting to MongoDB
mongoose
  .connect(mongoURI, {
    useNewUrlParser: false,
    useUnifiedTopology: true,
    useCreateIndex: true, // Deprecated in newer Mongoose versions; ensure compatibility
  })
  .then(() => console.log('MongoDB connected successfully!'))
  .catch((err) => console.error('MongoDB connection error:', err));

module.exports = mongoose;
