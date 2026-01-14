// models.js
const mongoose = require('./config/db');

// User Schema
const UserSchema = new mongoose.Schema({
  username: { type: String, required: true },
  email: { type: String, required: true, unique: true },
  passwordHash: { type: String, required: true },
  moodEntries: [
    {
      date: { type: Date, required: true },
      mood: { type: String, required: true },
      journalEntryId: { type: mongoose.Schema.Types.ObjectId, ref: 'JournalEntry' },
    },
  ],
  recommendations: [
    {
      recommendationId: { type: mongoose.Schema.Types.ObjectId, required: true },
      recommendationText: { type: String, required: true },
      date: { type: Date, required: true },
    },
  ],
  therapistId: { type: mongoose.Schema.Types.ObjectId, ref: 'Therapist' },
  paymentIds: [{ type: mongoose.Schema.Types.ObjectId, ref: 'Payment' }],
  role: { type: String, enum: ['user', 'therapist', 'admin'], required: true },
});

// Journal Entry Schema
const JournalEntrySchema = new mongoose.Schema({
  userId: { type: mongoose.Schema.Types.ObjectId, ref: 'User', required: true },
  entryDate: { type: Date, required: true },
  content: { type: String, required: true },
  mood: { type: String, required: true },
  sentimentScore: { type: Number, required: true },
});

// Payment Schema
const PaymentSchema = new mongoose.Schema({
  userId: { type: mongoose.Schema.Types.ObjectId, ref: 'User', required: true },
  amount: { type: Number, required: true },
  paymentDate: { type: Date, required: true },
  transactionStatus: { type: String, enum: ['Pending', 'Completed', 'Failed'], required: true },
});

// Therapist Schema
const TherapistSchema = new mongoose.Schema({
  name: { type: String, required: true },
  specialty: { type: String, required: true },
  location: { type: String, required: true },
  videoLink: { type: String, required: true },
  userIds: [{ type: mongoose.Schema.Types.ObjectId, ref: 'User' }],
});

// Models
const User = mongoose.model('User', UserSchema);
const JournalEntry = mongoose.model('JournalEntry', JournalEntrySchema);
const Payment = mongoose.model('Payment', PaymentSchema);
const Therapist = mongoose.model('Therapist', TherapistSchema);

module.exports = {
  User,
  JournalEntry,
  Payment,
  Therapist,
};
