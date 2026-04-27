import 'package:flutter/material.dart';

class SpecialistsScreen extends StatelessWidget {
  List<Map<String, dynamic>> specialists = [
    {'name': 'Dr. Maria Santos', 'specialty': 'Sleep Medicine', 'rating': 4.9, 'price': 800, 'available': true},
    {'name': 'Dr. Juan dela Cruz', 'specialty': 'Psychiatry', 'rating': 4.7, 'price': 950, 'available': true},
    {'name': 'Dr. Ana Reyes', 'specialty': 'Neurology', 'rating': 4.8, 'price': 1100, 'available': false},
    {'name': 'Dr. Carlo Mendoza', 'specialty': 'Psychology', 'rating': 4.6, 'price': 700, 'available': true},
    {'name': 'Dr. Sofia Lim', 'specialty': 'Behavioral Health', 'rating': 4.5, 'price': 750, 'available': false},
  ];

  void showBookingDialog(BuildContext context, Map<String, dynamic> specialist) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: Color(0xFF2D2B55),
        title: Text('Book Appointment', style: TextStyle(color: Colors.white)),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(specialist['name'], style: TextStyle(color: Color(0xFF9B59B6), fontWeight: FontWeight.bold)),
            SizedBox(height: 8),
            Text('Session fee: P${specialist['price']}', style: TextStyle(color: Colors.white70)),
            SizedBox(height: 8),
            Text(
              'Booking confirmed! A specialist will reach out within 24 hours.',
              style: TextStyle(color: Colors.white54, fontSize: 13),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text('Cancel', style: TextStyle(color: Colors.white54)),
          ),
          ElevatedButton(
            onPressed: () => Navigator.pop(context),
            style: ElevatedButton.styleFrom(
              backgroundColor: Color(0xFF9B59B6),
              foregroundColor: Colors.white,
            ),
            child: Text('Confirm'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Sleep Specialists', style: TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.bold)),
          SizedBox(height: 8),
          Text('Book a session with a licensed professional', style: TextStyle(color: Colors.white54)),
          SizedBox(height: 20),
          ...specialists.map((s) => buildCard(context, s)).toList(),
        ],
      ),
    );
  }

  Widget buildCard(BuildContext context, Map<String, dynamic> specialist) {
    return Container(
      margin: EdgeInsets.only(bottom: 16),
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(color: Color(0xFF2D2B55), borderRadius: BorderRadius.circular(12)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              CircleAvatar(
                backgroundColor: Color(0xFF9B59B6).withOpacity(0.3),
                child: Icon(Icons.person, color: Color(0xFF9B59B6)),
              ),
              SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(specialist['name'], style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                    Text(specialist['specialty'], style: TextStyle(color: Colors.white54, fontSize: 12)),
                  ],
                ),
              ),
              Container(
                padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: specialist['available']
                      ? Colors.greenAccent.withOpacity(0.2)
                      : Colors.redAccent.withOpacity(0.2),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  specialist['available'] ? 'Available' : 'Busy',
                  style: TextStyle(
                    color: specialist['available'] ? Colors.greenAccent : Colors.redAccent,
                    fontSize: 11,
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: 12),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  Icon(Icons.star, color: Colors.amber, size: 16),
                  SizedBox(width: 4),
                  Text('${specialist['rating']}', style: TextStyle(color: Colors.white)),
                  SizedBox(width: 12),
                  Text('P${specialist['price']}/session', style: TextStyle(color: Colors.white54, fontSize: 13)),
                ],
              ),
              ElevatedButton(
                onPressed: specialist['available'] ? () => showBookingDialog(context, specialist) : null,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Color(0xFF9B59B6),
                  foregroundColor: Colors.white,
                  disabledBackgroundColor: Colors.grey,
                  disabledForegroundColor: Colors.white60,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                ),
                child: Text('Book'),
              ),
            ],
          ),
        ],
      ),
    );
  }
}