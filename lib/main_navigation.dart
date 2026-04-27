import 'package:flutter/material.dart';
import 'home_screen.dart';
import 'journal_screen.dart';
import 'tasks_screen.dart';
import 'stretches_screen.dart';
import 'wearable_screen.dart';
import 'specialists_screen.dart';
import 'profile_screen.dart';

class MainNavigation extends StatefulWidget {
  @override
  State<MainNavigation> createState() => MainNavigationState();
}

class MainNavigationState extends State<MainNavigation> with SingleTickerProviderStateMixin {
  late TabController tabController;

  List<String> tabs = ['Home', 'Journal', 'Tasks', 'Stretches', 'Wearable', 'Specialists', 'Profile'];

  @override
  void initState() {
    super.initState();
    tabController = TabController(length: 7, vsync: this);
  }

  @override
  void dispose() {
    tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFF1A1A2E),
      appBar: AppBar(
        backgroundColor: Color(0xFF1A1A2E),
        elevation: 0,
        title: Text('Himbing PH', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
        bottom: TabBar(
          controller: tabController,
          isScrollable: true,
          indicatorColor: Color(0xFF9B59B6),
          labelColor: Color(0xFF9B59B6),
          unselectedLabelColor: Colors.white38,
          tabs: tabs.map((t) => Tab(text: t)).toList(),
        ),
      ),
      body: TabBarView(
        controller: tabController,
        children: [
          HomeScreen(),
          JournalScreen(),
          TasksScreen(),
          StretchesScreen(),
          WearableScreen(),
          SpecialistsScreen(),
          ProfileScreen(),
        ],
      ),
    );
  }
}