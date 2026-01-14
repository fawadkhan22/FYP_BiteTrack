const jwt = require('jsonwebtoken');
const Parent = require('../models/Parent');

const protect = async (req, res, next) => {
  const token = req.headers.authorization?.split(" ")[1];

  if (!token) return res.status(401).json({ message: 'Not authorized, no token' });

  try {
    const decoded = jwt.verify(token, process.env.JWT_SECRET);
    req.user = decoded; // { id: ..., role: ... }
    next();
  } catch (error) {
    res.status(401).json({ message: 'Token is not valid' });
  }
};

const isAdmin = (req, res, next) => {
  if (req.user?.role !== 'admin') {
    return res.status(403).json({ message: 'Access denied: Admins only' });
  }
  next();
};

const isParent = (req, res, next) => {
  if (req.user?.role !== 'parent') {
    return res.status(403).json({ message: 'Access denied: Parents only' });
  }
  next();
};

module.exports = {
  protect,
  isAdmin,
  isParent,
};
