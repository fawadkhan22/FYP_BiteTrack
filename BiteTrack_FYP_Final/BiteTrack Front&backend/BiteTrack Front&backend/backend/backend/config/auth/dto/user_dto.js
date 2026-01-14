const Joi = require('joi');

const userDtoSchema = Joi.object({
    email: Joi.string().email().required(),
    name: Joi.string().required(),
    password: Joi.string().min(6).required(),
    level: Joi.number().integer().min(1).required(),
});

// Validate a user object
function validateUser(userDto) {
    const { error, value } = userDtoSchema.validate(userDto);
    if (error) {
        throw new Error(error.details[0].message);
    }
    return value;
}
