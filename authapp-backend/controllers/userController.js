const UserData = require("../models/UserData");

exports.saveUserData = (req, res) => {

    const { userId, fullName, age, city } = req.body;

    UserData.save(userId, fullName, age, city, (err, result) => {

        if (err) {
            return res.status(500).json(err);
        }

        res.status(201).json({
            message: "User Data Saved Successfully"
        });

    });

};

exports.getUserData = (req, res) => {

    const userId = req.params.userId;

    UserData.getByUserId(userId, (err, result) => {

        if (err) {
            return res.status(500).json(err);
        }

        res.status(200).json(result);

    });

};