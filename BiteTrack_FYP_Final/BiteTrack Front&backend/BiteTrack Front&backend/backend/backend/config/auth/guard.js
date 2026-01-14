module.exports = (req, res, next) => {
    const token = req.headers['authorization'];

    if (!token) {
        return res.status(401).json({ message: 'Unauthorized access' });
    }

    // Add logic to validate token
    const isValid = true; // Replace with actual validation logic

    if (!isValid) {
        return res.status(401).json({ message: 'Invalid token' });
    }

    next();
};
