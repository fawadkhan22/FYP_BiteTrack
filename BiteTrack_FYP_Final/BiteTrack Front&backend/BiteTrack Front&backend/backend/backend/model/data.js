// seed.js
const { User, JournalEntry, Payment, Therapist } = require('./models');

async function Database() {
  try {
    // Clean all collections
    await User.deleteMany({});
    await JournalEntry.deleteMany({});
    await Payment.deleteMany({});
    await Therapist.deleteMany({});

    // Add a Therapist
    const therapist = new Therapist({
      name: 'Dr. Smith',
      specialty: 'Cognitive Behavioral Therapy',
      location: 'New York',
      videoLink: 'https://example.com/video',
      userIds: [],
    });
    await therapist.save();

    // Add a User
    const user = new User({
      username: 'john_doe',
      email: 'john.doe@example.com',
      passwordHash: 'hashed_password',
      moodEntries: [
        {
          date: new Date(),
          mood: 'happy',
          journalEntryId: null, // Will be populated later
        },
      ],
      recommendations: [
        {
          recommendationId: new mongoose.Types.ObjectId(),
          recommendationText: 'Practice mindfulness daily.',
          date: new Date(),
        },
      ],
      therapistId: therapist._id,
      paymentIds: [],
      role: 'user',
    });
    await user.save();

    // Add a Journal Entry
    const journalEntry = new JournalEntry({
      userId: user._id,
      entryDate: new Date(),
      content: 'Feeling great today after my morning run!',
      mood: 'happy',
      sentimentScore: 90,
    });
    await journalEntry.save();

    // Link Journal Entry to Mood Entry
    user.moodEntries[0].journalEntryId = journalEntry._id;
    await user.save();

    // Add a Payment
    const payment = new Payment({
      userId: user._id,
      amount: 50.0,
      paymentDate: new Date(),
      transactionStatus: 'Completed',
    });
    await payment.save();

    // Link Payment to User
    user.paymentIds.push(payment._id);
    await user.save();

    // Link User to Therapist
    therapist.userIds.push(user._id);
    await therapist.save();

    console.log('Database seeded successfully!');
    process.exit();
  } catch (err) {
    console.error('Error seeding database:', err);
    process.exit(1);
  }
}

seedDatabase();
