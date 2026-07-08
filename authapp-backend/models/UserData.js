const db = require("../config/db");
console.log("UserData model loaded");
const UserData = {

    save(userId, fullName, age, city, callback) {

        const sql = `
            INSERT INTO user_data(user_id, full_name, age, city)
            VALUES (?, ?, ?, ?)
        `;

        db.query(sql, [userId, fullName, age, city], callback);
    },

    getByUserId(userId, callback) {

        const sql = `
            SELECT * FROM user_data
            WHERE user_id = ?
        `;

        db.query(sql, [userId], callback);
    }

};

module.exports = UserData;