const User = require("../models/User");

exports.signup = (req, res) => {

    const { email, password } = req.body;

    if (!email || !password) {

        return res.status(400).json({
            message: "Email and Password are required"
        });

    }

    User.findByEmail(email, (err, result) => {

        if (err) {

            return res.status(500).json(err);

        }

        if (result.length > 0) {

            return res.status(400).json({
                message: "User already exists"
            });

        }

        User.create(email, password, (err, data) => {

            if (err) {

                return res.status(500).json(err);

            }

            res.status(201).json({

                message: "User Registered Successfully"

            });

        });

    });

};

exports.login = (req, res) => {

    const { email, password } = req.body;

    if (!email || !password) {
        return res.status(400).json({
            message: "Email and Password are required"
        });
    }

    User.findByEmail(email, (err, result) => {

        if (err) {
            return res.status(500).json(err);
        }

        if (result.length === 0) {
            return res.status(404).json({
                message: "User not found"
            });
        }

        const user = result[0];

        if (user.password !== password) {
            return res.status(401).json({
                message: "Invalid Password"
            });
        }

        res.status(200).json({

            message: "Login Successful",

            user: {
                id: user.id,
                email: user.email
            }

        });

    });

};