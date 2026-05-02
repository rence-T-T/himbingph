import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class TasksScreen extends StatefulWidget {
  @override
  State<TasksScreen> createState() => TasksScreenState();
}

class TasksScreenState extends State<TasksScreen> {
  final TextEditingController taskController = TextEditingController();
  final TextEditingController timeController = TextEditingController();
  String selectedPriority = 'Medium';

  String get uid => FirebaseAuth.instance.currentUser!.uid;

  CollectionReference get tasksRef => FirebaseFirestore.instance
      .collection('users')
      .doc(uid)
      .collection('tasks');

  @override
  void dispose() {
    taskController.dispose();
    timeController.dispose();
    super.dispose();
  }

  Future<void> addTask() async {
    if (taskController.text.trim().isEmpty) return;

    await tasksRef.add({
      'title': taskController.text.trim(),
      'time': timeController.text.trim().isEmpty ? 'No time set' : timeController.text.trim(),
      'priority': selectedPriority,
      'done': false,
      'createdAt': FieldValue.serverTimestamp(),
    });

    taskController.clear();
    timeController.clear();
    setState(() => selectedPriority = 'Medium');
    Navigator.pop(context);
  }

  Future<void> deleteTask(String docId) async {
    await tasksRef.doc(docId).delete();
  }

  Future<void> toggleTask(String docId, bool currentValue) async {
    await tasksRef.doc(docId).update({'done': !currentValue});
  }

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
      builder: (context) => StatefulBuilder(
        builder: (context, setSheetState) => Padding(
          padding: EdgeInsets.fromLTRB(20, 20, 20, MediaQuery.of(context).viewInsets.bottom + 20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text('Add Task',
                  style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
              SizedBox(height: 16),
              buildSheetField(taskController, 'Task title'),
              SizedBox(height: 12),
              buildSheetField(timeController, 'Time (e.g. 9:00 AM)'),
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
                  border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12), borderSide: BorderSide.none),
                ),
                items: ['High', 'Medium', 'Low']
                    .map((p) => DropdownMenuItem(value: p, child: Text(p)))
                    .toList(),
                onChanged: (val) => setSheetState(() => selectedPriority = val ?? 'Medium'),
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
      ),
    );
  }

  Widget buildSheetField(TextEditingController controller, String label) {
    return TextField(
      controller: controller,
      style: TextStyle(color: Colors.white),
      decoration: InputDecoration(
        labelText: label,
        labelStyle: TextStyle(color: Colors.white54),
        filled: true,
        fillColor: Color(0xFF1A1A2E),
        border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12), borderSide: BorderSide.none),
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
            Text("Tomorrow's Plan",
                style: TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.bold)),
            SizedBox(height: 8),
            Text('Plan ahead so your mind can rest', style: TextStyle(color: Colors.white54)),
            SizedBox(height: 20),
            Expanded(
              child: StreamBuilder<QuerySnapshot>(
                stream: tasksRef.orderBy('createdAt', descending: false).snapshots(),
                builder: (context, snapshot) {
                  if (snapshot.connectionState == ConnectionState.waiting) {
                    return Center(child: CircularProgressIndicator(color: Color(0xFF9B59B6)));
                  }
                  if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
                    return Center(
                      child: Text('No tasks yet. Tap + to add one.',
                          style: TextStyle(color: Colors.white38)),
                    );
                  }
                  return ListView(
                    children: snapshot.data!.docs.map((doc) {
                      final data = doc.data() as Map<String, dynamic>;
                      return buildTaskCard(doc.id, data);
                    }).toList(),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget buildTaskCard(String docId, Map<String, dynamic> task) {
    final bool done = task['done'] ?? false;
    final String priority = task['priority'] ?? 'Medium';

    return Container(
      margin: EdgeInsets.only(bottom: 12),
      padding: EdgeInsets.all(12),
      decoration: BoxDecoration(
          color: Color(0xFF2D2B55), borderRadius: BorderRadius.circular(12)),
      child: Row(
        children: [
          Checkbox(
            value: done,
            onChanged: (val) => toggleTask(docId, done),
            activeColor: Color(0xFF9B59B6),
          ),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  task['title'] ?? '',
                  style: TextStyle(
                    color: done ? Colors.white38 : Colors.white,
                    decoration: done ? TextDecoration.lineThrough : null,
                  ),
                ),
                SizedBox(height: 4),
                Row(
                  children: [
                    Text(task['time'] ?? '', style: TextStyle(color: Colors.white54, fontSize: 12)),
                    SizedBox(width: 8),
                    Container(
                      padding: EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                      decoration: BoxDecoration(
                        color: priorityColor(priority).withOpacity(0.2),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Text(
                        priority,
                        style: TextStyle(color: priorityColor(priority), fontSize: 11),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          IconButton(
            icon: Icon(Icons.delete_outline, color: Colors.white38),
            onPressed: () => deleteTask(docId),
          ),
        ],
      ),
    );
  }
}