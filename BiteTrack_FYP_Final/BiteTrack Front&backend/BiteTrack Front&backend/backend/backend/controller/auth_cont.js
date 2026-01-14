const express = require('express');
const router = express.Router();
const AuthService = require('./auth.service');
const authGuard = require('./auth.guard');

const authService = new AuthService();

// Signup route
router.post('/auth/signup', async (req, res) => {
    try {
        const result = await authService.signUp(req.body);
        res.status(201).json(result);
    } catch (error) {
        res.status(400).json({ message: error.message });
    }
});

// Login route
router.post('/login', async (req, res) => {
    try {
        const result = await authService.login(req.body);
        res.status(200).json(result);
    } catch (error) {
        res.status(400).json({ message: error.message });
    }
});

// Protected route to get users
router.get('/users', authGuard, async (req, res) => {
    try {
        const users = await authService.getUsers();
        res.status(200).json(users);
    } catch (error) {
        res.status(400).json({ message: error.message });
    }
});

module.exports = router;
