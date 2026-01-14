// const Order = require('../models/Order');
// const Student = require('../models/Student');
// const FoodItem = require('../models/FoodItem');
// const sendEmail = require('../utils/sendEmail'); 

// exports.placeOrder = async (req, res) => {
//   try {
//     const { studentId, items } = req.body;

//     let totalPoints = 0;

//     for (const item of items) {
//       const foodItem = await FoodItem.findById(item.foodItemId);
//       if (!foodItem || foodItem.stock < item.quantity) {
//         return res.status(400).json({ message: 'Invalid item or insufficient stock' });
//       }

//       totalPoints += foodItem.points * item.quantity;
//     }

//     const student = await Student.findById(studentId);
//     if (!student || student.balance < totalPoints) {
//       return res.status(400).json({ message: 'Insufficient balance' });
//     }

//     const order = new Order({ studentId, items, totalPoints });
//     await order.save();

//     student.balance -= totalPoints;
//     await student.save();

//     // Deduct stock
//     for (const item of items) {
//       const foodItem = await FoodItem.findById(item.foodItemId);
//       foodItem.stock -= item.quantity;
//       await foodItem.save();
//     }

//     // res.status(200).json({ message: 'Order placed successfully', order });
//     res.status(200).json({
//   success: true,
//   message: 'Order placed successfully',
//   order
// });

//   } catch (error) {
//     res.status(500).json({ message: 'Error placing order', error });
//   }
// };

// exports.getOrdersByStudent = async (req, res) => {
//   try {
//     const { studentId } = req.params;
//     const orders = await Order.find({ studentId }).populate('items.foodItemId');
//     res.status(200).json({ orders });
//   } catch (error) {
//     res.status(500).json({ message: 'Error fetching orders', error });
//   }
// };

// exports.getAllOrders = async (req, res) => {
//   try {
//     const orders = await Order.find()
//       .populate('studentId', 'name') // populate student name
//       .populate('items.foodItemId', 'name points'); // populate food item name & points

//     res.status(200).json({ success: true, orders });
//   } catch (error) {
//     console.error('❌ Error fetching all orders:', error);
//     res.status(500).json({ success: false, message: 'Error fetching all orders', error });
//   }
// };


const Order = require('../models/Order');
const Student = require('../models/Student');
const FoodItem = require('../models/FoodItem');
const Parent = require('../models/Parent');
const sendEmail = require('../utils/sendEmail'); // Make sure this path is correct


// exports.placeOrder = async (req, res) => {
//   try {
//     const { studentId, items } = req.body;

//     let totalPoints = 0;

//     for (const item of items) {
//       const foodItem = await FoodItem.findById(item.foodItemId);
//       if (!foodItem || foodItem.stock < item.quantity) {
//         return res.status(400).json({ message: 'Invalid item or insufficient stock' });
//       }

//       totalPoints += foodItem.points * item.quantity;
//     }

//     const student = await Student.findById(studentId);
//     if (!student || student.balance < totalPoints) {
//       return res.status(400).json({ message: 'Insufficient balance' });
//     }

//     const order = new Order({ studentId, items, totalPoints });
//     await order.save();

//     student.balance -= totalPoints;
//     await student.save();

//     // Deduct stock
//     for (const item of items) {
//       const foodItem = await FoodItem.findById(item.foodItemId);
//       foodItem.stock -= item.quantity;
//       await foodItem.save();
//     }

//     // res.status(200).json({ message: 'Order placed successfully', order });
//     res.status(200).json({
//   success: true,
//   message: 'Order placed successfully',
//   order
// });

//   } catch (error) {
//     res.status(500).json({ message: 'Error placing order', error });
//   }
// };

exports.placeOrder = async (req, res) => {
  try {
    const { studentId, items } = req.body;

    let totalPoints = 0;

    // Validate and calculate total points
    for (const item of items) {
      const foodItem = await FoodItem.findById(item.foodItemId);
      if (!foodItem || foodItem.stock < item.quantity) {
        return res.status(400).json({ message: 'Invalid item or insufficient stock' });
      }

      totalPoints += foodItem.points * item.quantity;
    }

    const student = await Student.findById(studentId).populate('parentId');
    if (!student || student.balance < totalPoints) {
      return res.status(400).json({ message: 'Insufficient balance' });
    }

    // Save order
    const order = new Order({ studentId, items, totalPoints });
    await order.save();

    // Update student balance
    student.balance -= totalPoints;
    await student.save();

    // Update stock
    for (const item of items) {
      const foodItem = await FoodItem.findById(item.foodItemId);
      foodItem.stock -= item.quantity;
      await foodItem.save();
    }

    // Send email notification to parent
    try {
      const parent = student.parentId;
      const itemListHtml = items.map(async (item) => {
        const food = await FoodItem.findById(item.foodItemId);
        return `<li>${food.name} x ${item.quantity}</li>`;
      });
      const resolvedItemList = await Promise.all(itemListHtml);

      await sendEmail({
        to: parent.email,
        subject: `New Order from ${student.name}`,
        html: `
          <p>Dear ${parent.name},</p>
          <p>Your child <strong>${student.name}</strong> has just placed an order from the school cafeteria.</p>
          <p><strong>Order Summary:</strong></p>
          <ul>${resolvedItemList.join('')}</ul>
          <p>Total Points Used: <strong>${totalPoints}</strong></p>
          <p>Remaining Balance: <strong>${student.balance}</strong></p>
          <p>Thank you,<br>BiteTrack Team</p>
        `,
      });
    } catch (emailErr) {
      console.error('Email sending failed:', emailErr.message);
    }

    res.status(200).json({
      success: true,
      message: 'Order placed successfully',
      order
    });

  } catch (error) {
    res.status(500).json({ message: 'Error placing order', error });
  }
};


exports.getOrdersByStudent = async (req, res) => {
  try {
    const { studentId } = req.params;
    const orders = await Order.find({ studentId }).populate('items.foodItemId');
    res.status(200).json({ orders });
  } catch (error) {
    res.status(500).json({ message: 'Error fetching orders', error });
  }
};

exports.getAllOrders = async (req, res) => {
  try {
    const orders = await Order.find()
      .populate('studentId', 'name') // populate student name
      .populate('items.foodItemId', 'name points'); // populate food item name & points

    res.status(200).json({ success: true, orders });
  } catch (error) {
    console.error('❌ Error fetching all orders:', error);
    res.status(500).json({ success: false, message: 'Error fetching all orders', error });
  }
};


