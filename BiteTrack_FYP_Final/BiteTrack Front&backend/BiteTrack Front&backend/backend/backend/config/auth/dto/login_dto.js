const Joi = require('joi');

const loginDtoSchema = Joi.object({
    email: Joi.string().email().required(),
    password: Joi.string().min(6).required(),
});

// Validate a login object
function validateLogin(loginDto) {
    const { error, value } = loginDtoSchema.validate(loginDto);
    if (error) {
        throw new Error(error.details[0].message);
    }
    return value;
}

// Example Usage
try {
    const loginData = validateLogin({ email: 'user@example.com', password: '123456' });
    console.log('Login data is valid:', loginData);
} catch (err) {
    console.error('Validation error:', err.message);
}
