import 'package:flutter/material.dart';

class StretchesScreen extends StatefulWidget {
  @override
  State<StretchesScreen> createState() => StretchesScreenState();
}

class StretchesScreenState extends State<StretchesScreen> {
  List<Map<String, dynamic>> stretches = [
    {
      'name': 'Neck and Shoulder Roll',
      'duration': '45 sec',
      'description': 'Slowly roll your neck clockwise, 3 times each direction. Keep shoulders relaxed.',
      'done': false,
    },
    {
      'name': 'Spinal Stretch',
      'duration': '1 min',
      'description': 'Sit upright and gently twist your torso left and right. Hold each side for 10 seconds.',
      'done': false,
    },
    {
      'name': 'Deep Breathing',
      'duration': '2 min',
      'description': 'Inhale for 4 counts, hold for 4, exhale for 8. Repeat 6 times.',
      'done': false,
    },
    {
      'name': "Child's Pose",
      'duration': '1 min',
      'description': 'Kneel and stretch arms forward on the floor. Focus on relaxing your lower back.',
      'done': false,
    },
    {
      'name': 'Legs Up the Wall',
      'duration': '2 min',
      'description': 'Lie on your back and rest your legs vertically against the wall. Great for circulation.',
      'done': false,
    },
  ];

  int activeIndex = -1;

  @override
  Widget build(BuildContext context) {
    int completedCount = stretches.where((s) => s['done'] == true).length;

    return SingleChildScrollView(
      padding: EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Stretches', style: TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.bold)),
          SizedBox(height: 8),
          Text('Release physical tension before sleep', style: TextStyle(color: Colors.white54)),
          SizedBox(height: 12),
          LinearProgressIndicator(
            value: completedCount / stretches.length,
            backgroundColor: Color(0xFF2D2B55),
            valueColor: AlwaysStoppedAnimation(Color(0xFF9B59B6)),
          ),
          SizedBox(height: 8),
          Text('$completedCount of ${stretches.length} completed', style: TextStyle(color: Colors.white54, fontSize: 12)),
          SizedBox(height: 20),
          ...stretches.asMap().entries.map((entry) {
            int index = entry.key;
            Map<String, dynamic> stretch = entry.value;
            bool isActive = activeIndex == index;

            return GestureDetector(
              onTap: () => setState(() => activeIndex = isActive ? -1 : index),
              child: Container(
                margin: EdgeInsets.only(bottom: 12),
                decoration: BoxDecoration(
                  color: Color(0xFF2D2B55),
                  borderRadius: BorderRadius.circular(12),
                  border: isActive ? Border.all(color: Color(0xFF9B59B6)) : null,
                ),
                child: Column(
                  children: [
                    ListTile(
                      leading: Icon(
                        stretch['done'] ? Icons.check_circle : Icons.self_improvement,
                        color: stretch['done'] ? Colors.greenAccent : Color(0xFF9B59B6),
                      ),
                      title: Text(stretch['name'], style: TextStyle(color: Colors.white)),
                      subtitle: Text(stretch['duration'], style: TextStyle(color: Colors.white54)),
                      trailing: Icon(isActive ? Icons.expand_less : Icons.expand_more, color: Colors.white54),
                    ),
                    if (isActive)
                      Padding(
                        padding: EdgeInsets.fromLTRB(16, 0, 16, 16),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(stretch['description'], style: TextStyle(color: Colors.white70)),
                            SizedBox(height: 12),
                            ElevatedButton(
                              onPressed: () => setState(() {
                                stretches[index]['done'] = !stretches[index]['done'];
                                activeIndex = -1;
                              }),
                              style: ElevatedButton.styleFrom(
                                backgroundColor: stretch['done'] ? Colors.grey : Color(0xFF9B59B6),
                                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                              ),
                              child: Text(stretch['done'] ? 'Mark Undone' : 'Mark Done'),
                            ),
                          ],
                        ),
                      ),
                  ],
                ),
              ),
            );
          }).toList(),
        ],
      ),
    );
  }
}