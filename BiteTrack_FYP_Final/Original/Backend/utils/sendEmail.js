// const nodemailer = require('nodemailer');

// const sendEmail = async (to, subject, html) => {
//   try {
//     const transporter = nodemailer.createTransport({
//       service: 'gmail',
//       auth: {
//         user: process.env.EMAIL_USER,      // Set in .env
//         pass: process.env.EMAIL_PASSWORD,  // App password
//       },
//     });

//     const mailOptions = {
//       from: process.env.EMAIL_USER,
//       to,
//       subject,
//       html,
//     };

//     await transporter.sendMail(mailOptions);
//   } catch (error) {
//     console.error('Email error:', error);
//   }
// };

// module.exports = sendEmail;


const nodemailer = require('nodemailer');

const sendEmail = async ({ to, subject, text, html }) => {
  const transporter = nodemailer.createTransport({
    service: 'gmail',
    auth: {
      user: process.env.EMAIL_USER,   // Add to .env
      pass: process.env.EMAIL_PASS,   // Add to .env
    },
  });

  const mailOptions = {
    from: `"BiteTrack" <${process.env.EMAIL_USER}>`,
    to,
    subject,
    text,
    html,
  };

  await transporter.sendMail(mailOptions);
};

module.exports = sendEmail;
