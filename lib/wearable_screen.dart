import 'package:flutter/material.dart';
import 'dart:math';

class WearableScreen extends StatefulWidget {
  @override
  State<WearableScreen> createState() => WearableScreenState();
}

class WearableScreenState extends State<WearableScreen> {
  Random random = Random();
  bool isConnected = false;
  int heartRate = 0;
  int spO2 = 0;
  double accelX = 0;
  double accelY = 0;
  double accelZ = 0;
  double gyroX = 0;
  double gyroY = 0;
  double gyroZ = 0;
  String sleepPosition = '';
  bool hapticActive = false;

  List<String> positions = ['Supine', 'Left Side', 'Right Side', 'Prone'];

  @override
  void initState() {
    super.initState();
    generateData();
  }

  void generateData() {
    heartRate = 58 + random.nextInt(25);
    spO2 = 94 + random.nextInt(6);
    accelX = (random.nextDouble() * 2 - 1);
    accelY = (random.nextDouble() * 2 - 1);
    accelZ = (random.nextDouble() * 2 - 1);
    gyroX = (random.nextDouble() * 10 - 5);
    gyroY = (random.nextDouble() * 10 - 5);
    gyroZ = (random.nextDouble() * 10 - 5);
    sleepPosition = positions[random.nextInt(positions.length)];
    hapticActive = random.nextBool();
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('Wearable Data', style: TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.bold)),
              IconButton(
                icon: Icon(Icons.refresh, color: Color(0xFF9B59B6)),
                onPressed: () => setState(() => generateData()),
              ),
            ],
          ),
          SizedBox(height: 8),
          Row(
            children: [
              Container(
                width: 10,
                height: 10,
                decoration: BoxDecoration(
                  color: isConnected ? Colors.greenAccent : Colors.redAccent,
                  shape: BoxShape.circle,
                ),
              ),
              SizedBox(width: 8),
              Text(isConnected ? 'Connected' : 'Simulated', style: TextStyle(color: Colors.white54)),
              Spacer(),
              Switch(
                value: isConnected,
                onChanged: (val) => setState(() => isConnected = val),
                activeColor: Color(0xFF9B59B6),
              ),
            ],
          ),
          SizedBox(height: 20),
          buildSectionLabel('MAX30102 - Heart Rate and SpO2'),
          SizedBox(height: 12),
          Row(
            children: [
              Expanded(child: buildMetricCard('Heart Rate', '$heartRate', 'bpm', Icons.favorite, Colors.redAccent)),
              SizedBox(width: 12),
              Expanded(child: buildMetricCard('SpO2', '$spO2', '%', Icons.water_drop, Colors.blueAccent)),
            ],
          ),
          SizedBox(height: 20),
          buildSectionLabel('MPU-6050 - Accelerometer'),
          SizedBox(height: 12),
          Row(
            children: [
              Expanded(child: buildMetricCard('Accel X', accelX.toStringAsFixed(2), 'g', Icons.swap_horiz, Colors.orangeAccent)),
              SizedBox(width: 12),
              Expanded(child: buildMetricCard('Accel Y', accelY.toStringAsFixed(2), 'g', Icons.swap_vert, Colors.orangeAccent)),
              SizedBox(width: 12),
              Expanded(child: buildMetricCard('Accel Z', accelZ.toStringAsFixed(2), 'g', Icons.height, Colors.orangeAccent)),
            ],
          ),
          SizedBox(height: 20),
          buildSectionLabel('MPU-6050 - Gyroscope'),
          SizedBox(height: 12),
          Row(
            children: [
              Expanded(child: buildMetricCard('Gyro X', gyroX.toStringAsFixed(2), 'dps', Icons.rotate_left, Colors.purpleAccent)),
              SizedBox(width: 12),
              Expanded(child: buildMetricCard('Gyro Y', gyroY.toStringAsFixed(2), 'dps', Icons.rotate_right, Colors.purpleAccent)),
              SizedBox(width: 12),
              Expanded(child: buildMetricCard('Gyro Z', gyroZ.toStringAsFixed(2), 'dps', Icons.rotate_90_degrees_ccw, Colors.purpleAccent)),
            ],
          ),
          SizedBox(height: 20),
          buildSectionLabel('Sleep Position (MPU-6050)'),
          SizedBox(height: 12),
          buildWideCard('Current Position', sleepPosition, Icons.accessibility_new, Colors.tealAccent),
          SizedBox(height: 20),
          buildSectionLabel('DRV2605L - Haptic Feedback'),
          SizedBox(height: 12),
          buildWideCard('Haptic Status', hapticActive ? 'Active' : 'Inactive', Icons.touch_app, hapticActive ? Colors.greenAccent : Colors.white38),
        ],
      ),
    );
  }

  Widget buildSectionLabel(String label) {
    return Text(label, style: TextStyle(color: Color(0xFF9B59B6), fontSize: 13, fontWeight: FontWeight.bold));
  }

  Widget buildMetricCard(String label, String value, String unit, IconData icon, Color color) {
    return Container(
      padding: EdgeInsets.all(12),
      decoration: BoxDecoration(color: Color(0xFF2D2B55), borderRadius: BorderRadius.circular(12)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: color, size: 22),
          SizedBox(height: 8),
          Text(value, style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
          Text(unit, style: TextStyle(color: Colors.white54, fontSize: 11)),
          Text(label, style: TextStyle(color: Colors.white54, fontSize: 11)),
        ],
      ),
    );
  }

  Widget buildWideCard(String label, String value, IconData icon, Color color) {
    return Container(
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(color: Color(0xFF2D2B55), borderRadius: BorderRadius.circular(12)),
      child: Row(
        children: [
          Icon(icon, color: color, size: 28),
          SizedBox(width: 16),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(label, style: TextStyle(color: Colors.white54, fontSize: 12)),
              Text(value, style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
            ],
          ),
        ],
      ),
    );
  }
}