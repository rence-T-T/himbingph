import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';

class HomeScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    User? user = FirebaseAuth.instance.currentUser;
    String name = user?.displayName ?? 'User';

    return SingleChildScrollView(
      padding: EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Good evening,', style: TextStyle(color: Colors.white54, fontSize: 16)),
          Text(name, style: TextStyle(color: Colors.white, fontSize: 28, fontWeight: FontWeight.bold)),
          SizedBox(height: 20),
          Container(
            padding: EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: Color(0xFF2D2B55),
              borderRadius: BorderRadius.circular(16),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                buildStat('Sleep Score', '78'),
                buildStat('Streak', '5 days'),
                buildStat('Last Session', '7.2 hrs'),
              ],
            ),
          ),
          SizedBox(height: 24),
          Text("Tonight's Routine", style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
          SizedBox(height: 12),
          buildRoutineCard('Journal', 'Offload your thoughts', Icons.book),
          buildRoutineCard('Tasks', 'Plan tomorrow', Icons.calendar_today),
          buildRoutineCard('Stretches', 'Release tension', Icons.self_improvement),
          SizedBox(height: 24),
          Text('Sleep Tips', style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
          SizedBox(height: 12),
          buildTip('Avoid screens 30 minutes before bed to reduce blue light exposure.'),
          buildTip('A consistent sleep schedule helps regulate your body clock.'),
          buildTip('Deep breathing lowers your heart rate and prepares you for sleep.'),
        ],
      ),
    );
  }

  Widget buildStat(String label, String value) {
    return Column(
      children: [
        Text(value, style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold)),
        SizedBox(height: 4),
        Text(label, style: TextStyle(color: Colors.white54, fontSize: 12)),
      ],
    );
  }

  Widget buildRoutineCard(String title, String subtitle, IconData icon) {
    return Container(
      margin: EdgeInsets.only(bottom: 12),
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(color: Color(0xFF2D2B55), borderRadius: BorderRadius.circular(12)),
      child: Row(
        children: [
          Icon(icon, color: Color(0xFF9B59B6)),
          SizedBox(width: 16),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title, style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
              Text(subtitle, style: TextStyle(color: Colors.white54, fontSize: 12)),
            ],
          ),
        ],
      ),
    );
  }

  Widget buildTip(String tip) {
    return Container(
      margin: EdgeInsets.only(bottom: 12),
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(color: Color(0xFF2D2B55), borderRadius: BorderRadius.circular(12)),
      child: Text(tip, style: TextStyle(color: Colors.white70, fontSize: 14)),
    );
  }
}