const Task = require("../models/taskModel");

// ADD TASK
const addTask = async (req, res) => {
  try {
    const { title, description, isPrimary, endDate } = req.body;

    if (!title || !description || !endDate) {
      return res.status(400).json({
        message: "title, description, endDate are required"
      });
    }

    const task = new Task({
      title,
      description,
      isPrimary: isPrimary ?? false,
      endDate
    });

    await task.save();

    res.status(201).json({
      message: "Task added successfully",
      data: task
    });
  } catch (err) {
    res.status(500).json({ message: err.message });
  }
};

// GET ALL TASKS
const getAllTasks = async (req, res) => {
  try {
    const tasks = await Task.find();
    res.status(200).json({ data: tasks });
  } catch (err) {
    res.status(500).json({ message: err.message });
  }
};

module.exports = { addTask, getAllTasks };
