const express = require("express");
const router = express.Router();

const userController = require("../controllers/userController");

router.post("/save", userController.saveUserData);

router.get("/:userId", userController.getUserData);

module.exports = router;