
const mongoose = require("mongoose");

const connectDB = async () => {
  try {
    await mongoose.connect(
      "mongodb+srv://sailajabevara2006_db_user:bnrk6OOmBFJQZ27a@cluster0.0vvade2.mongodb.net/task"
    );
    console.log("MongoDB connected");
  } catch (error) {
    console.error("DB Error:", error.message);
    process.exit(1);
  }
};

module.exports = connectDB;
