import 'package:flutter/material.dart';

class TasksScreen extends StatefulWidget {
  @override
  State<TasksScreen> createState() => TasksScreenState();
}

class TasksScreenState extends State<TasksScreen> {
  List<Map<String, dynamic>> tasks = [
    {'title': 'Team standup', 'time': '8:00 AM', 'priority': 'High', 'done': false},
    {'title': 'Q3 report draft', 'time': '9:00 AM', 'priority': 'High', 'done': false},
    {'title': 'Email replies', 'time': '1:00 PM', 'priority': 'Low', 'done': false},
    {'title': 'Client presentation', 'time': '3:30 PM', 'priority': 'Medium', 'done': false},
  ];

  TextEditingController taskController = TextEditingController();
  TextEditingController timeController = TextEditingController();
  String selectedPriority = 'Medium';

  @override
  void dispose() {
    taskController.dispose();
    timeController.dispose();
    super.dispose();
  }

  void addTask() {
    if (taskController.text.trim().isEmpty) return;
    setState(() {
      tasks.add({
        'title': taskController.text.trim(),
        'time': timeController.text.trim().isEmpty ? 'No time set' : timeController.text.trim(),
        'priority': selectedPriority,
        'done': false,
      });
      taskController.clear();
      timeController.clear();
      selectedPriority = 'Medium';
    });
    Navigator.pop(context);
  }

  void deleteTask(int index) => setState(() => tasks.removeAt(index));

  void toggleTask(int index) => setState(() => tasks[index]['done'] = !tasks[index]['done']);

  Color priorityColor(String priority) {
    if (priority == 'High') return Colors.redAccent;
    if (priority == 'Medium') return Colors.orangeAccent;
    return Colors.greenAccent;
  }

  void showAddTask() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Color(0xFF2D2B55),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(20))),
      builder: (context) => Padding(
        padding: EdgeInsets.fromLTRB(20, 20, 20, MediaQuery.of(context).viewInsets.bottom + 20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text('Add Task', style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
            SizedBox(height: 16),
            buildSheetField(taskController, 'Task title', false),
            SizedBox(height: 12),
            buildSheetField(timeController, 'Time (e.g. 9:00 AM)', false),
            SizedBox(height: 12),
            DropdownButtonFormField<String>(
              value: selectedPriority,
              dropdownColor: Color(0xFF1A1A2E),
              style: TextStyle(color: Colors.white),
              decoration: InputDecoration(
                labelText: 'Priority',
                labelStyle: TextStyle(color: Colors.white54),
                filled: true,
                fillColor: Color(0xFF1A1A2E),
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide.none),
              ),
              items: ['High', 'Medium', 'Low']
                  .map((p) => DropdownMenuItem(value: p, child: Text(p)))
                  .toList(),
              onChanged: (val) => selectedPriority = val ?? 'Medium',
            ),
            SizedBox(height: 16),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: addTask,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Color(0xFF9B59B6),
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  padding: EdgeInsets.symmetric(vertical: 14),
                ),
                child: Text('Add Task'),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget buildSheetField(TextEditingController controller, String label, bool obscure) {
    return TextField(
      controller: controller,
      obscureText: obscure,
      style: TextStyle(color: Colors.white),
      decoration: InputDecoration(
        labelText: label,
        labelStyle: TextStyle(color: Colors.white54),
        filled: true,
        fillColor: Color(0xFF1A1A2E),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide.none),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFF1A1A2E),
      floatingActionButton: FloatingActionButton(
        onPressed: showAddTask,
        backgroundColor: Color(0xFF9B59B6),
        child: Icon(Icons.add),
      ),
      body: Padding(
        padding: EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("Tomorrow's Plan", style: TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.bold)),
            SizedBox(height: 8),
            Text('Plan ahead so your mind can rest', style: TextStyle(color: Colors.white54)),
            SizedBox(height: 20),
            Expanded(
              child: ListView.builder(
                itemCount: tasks.length,
                itemBuilder: (context, index) {
                  Map<String, dynamic> task = tasks[index];
                  return Container(
                    margin: EdgeInsets.only(bottom: 12),
                    padding: EdgeInsets.all(12),
                    decoration: BoxDecoration(color: Color(0xFF2D2B55), borderRadius: BorderRadius.circular(12)),
                    child: Row(
                      children: [
                        Checkbox(
                          value: task['done'],
                          onChanged: (val) => toggleTask(index),
                          activeColor: Color(0xFF9B59B6),
                        ),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                task['title'],
                                style: TextStyle(
                                  color: task['done'] ? Colors.white38 : Colors.white,
                                  decoration: task['done'] ? TextDecoration.lineThrough : null,
                                ),
                              ),
                              SizedBox(height: 4),
                              Row(
                                children: [
                                  Text(task['time'], style: TextStyle(color: Colors.white54, fontSize: 12)),
                                  SizedBox(width: 8),
                                  Container(
                                    padding: EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                                    decoration: BoxDecoration(
                                      color: priorityColor(task['priority']).withOpacity(0.2),
                                      borderRadius: BorderRadius.circular(8),
                                    ),
                                    child: Text(
                                      task['priority'],
                                      style: TextStyle(color: priorityColor(task['priority']), fontSize: 11),
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                        IconButton(
                          icon: Icon(Icons.delete_outline, color: Colors.white38),
                          onPressed: () => deleteTask(index),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}