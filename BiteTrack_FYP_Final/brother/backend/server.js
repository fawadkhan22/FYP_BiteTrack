const express = require('express');
const { MongoClient } = require('mongodb');

// Initialize the Express app
const app = express();
app.use(express.json()); // Middleware to parse JSON payloads

// MongoDB Connection URI and Database Name
const uri = 'mongodb+srv://bscs2112111:bitetrack123@cluster0.wjod2.mongodb.net/';
const dbName = 'RFID'; // Replace with your actual database name

// Connect to MongoDB
MongoClient.connect(uri, { useNewUrlParser: true, useUnifiedTopology: true })
  .then(client => {
    console.log('Connected to MongoDB Atlas');
    const db = client.db(dbName);

    // Collections
    const students = db.collection('students');
    const studentUIDs = db.collection('Student_UIDs'); // New collection for UIDs and timestamps

    // API Route to Get All Students
    app.get('/students', async (req, res) => {
      try {
        const data = await students.find().toArray();
        res.json(data); // Send all student data as JSON
      } catch (error) {
        console.error('Error fetching data:', error);
        res.status(500).json({ status: 'error', message: 'Server error' });
      }
    });
    app.get('/Student_UIDs', async (req, res) => {
      try {
        const data = await studentUIDs.find().toArray();
        res.json(data); // Send all student data as JSON
      } catch (error) {
        console.error('Error fetching data:', error);
        res.status(500).json({ status: 'error', message: 'Server error' });
      }
    });

    // API Route to Store UID with Timestamp
    app.post('/student_uids', async (req, res) => {
      try {
        const { uid, timestamp } = req.body;

        // Validate the incoming data
        if (!uid || !timestamp) {
          return res.status(400).json({ status: 'error', message: 'UID and timestamp are required' });
        }

        // Insert the UID and timestamp into the collection
        const result = await studentUIDs.insertOne({ uid, timestamp });
        res.status(201).json({ status: 'success', message: 'UID stored successfully', result });
      } catch (error) {
        console.error('Error storing UID:', error);
        res.status(500).json({ status: 'error', message: 'Server error' });
      }
    });

    // Start the Express server
    app.listen(3000, () => console.log('Server running on http://localhost:3000'));
  })
  .catch(error => {
    console.error('Error connecting to MongoDB:', error);
  });
