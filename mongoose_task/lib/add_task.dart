import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class AddTask extends StatefulWidget {
  const AddTask({super.key});

  @override
  State<AddTask> createState() => _AddTaskState();
}

class _AddTaskState extends State<AddTask> {
  final TextEditingController titleController = TextEditingController();
  final TextEditingController descController = TextEditingController();
  final TextEditingController endDateController = TextEditingController();

  final String baseUrl = "http://10.70.66.251:7000";

  Future<void> addTask() async {
    final response = await http.post(
      Uri.parse("$baseUrl/api/task/add"),
      headers: {"Content-Type": "application/json"},
      body: jsonEncode({
        "title": titleController.text,
        "description": descController.text,
        "endDate": endDateController.text,
        "isPrimary": false
      }),
    );

    if (response.statusCode == 201) {
      Navigator.pop(context); 
    } else {
      print("Failed to add task");
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Add Task")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: titleController,
              decoration: const InputDecoration(labelText: "Title"),
            ),
            TextField(
              controller: descController,
              decoration: const InputDecoration(labelText: "Description"),
            ),
            TextField(
              controller: endDateController,
              decoration: const InputDecoration(labelText: "End Date"),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: addTask,
              child: const Text("ADD TASK"),
            ),
          ],
        ),
      ),
    );
  }
}
