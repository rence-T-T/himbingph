import 'package:flutter/material.dart';

class JournalScreen extends StatefulWidget {
  @override
  State<JournalScreen> createState() => JournalScreenState();
}

class JournalScreenState extends State<JournalScreen> {
  List<String> prompts = [
    "What's one thing from today that's still on your mind?",
    "What are you grateful for today?",
    "What could you have done differently today?",
    "What made you smile today?",
    "What's worrying you about tomorrow?",
  ];

  int currentPromptIndex = 0;
  TextEditingController journalController = TextEditingController();
  List<Map<String, String>> entries = [];
  bool saved = false;

  @override
  void dispose() {
    journalController.dispose();
    super.dispose();
  }

  void saveEntry() {
    if (journalController.text.trim().isEmpty) return;
    setState(() {
      entries.insert(0, {
        'prompt': prompts[currentPromptIndex],
        'entry': journalController.text.trim(),
        'date': DateTime.now().toString().substring(0, 10),
      });
      journalController.clear();
      saved = true;
      currentPromptIndex = (currentPromptIndex + 1) % prompts.length;
    });
    Future.delayed(Duration(seconds: 2), () {
      if (mounted) setState(() => saved = false);
    });
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Guided Journaling', style: TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.bold)),
          SizedBox(height: 8),
          Text('Offload your thoughts before sleep', style: TextStyle(color: Colors.white54)),
          SizedBox(height: 20),
          Container(
            padding: EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Color(0xFF2D2B55),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: Color(0xFF9B59B6)),
            ),
            child: Text(prompts[currentPromptIndex], style: TextStyle(color: Colors.white, fontSize: 16)),
          ),
          SizedBox(height: 16),
          TextField(
            controller: journalController,
            maxLines: 6,
            style: TextStyle(color: Colors.white),
            decoration: InputDecoration(
              hintText: 'Write your thoughts here...',
              hintStyle: TextStyle(color: Colors.white38),
              filled: true,
              fillColor: Color(0xFF2D2B55),
              border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide.none),
            ),
          ),
          SizedBox(height: 12),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: saveEntry,
              style: ElevatedButton.styleFrom(
                backgroundColor: Color(0xFF9B59B6),
                foregroundColor: Colors.white,
                padding: EdgeInsets.symmetric(vertical: 14),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              ),
              child: Text(saved ? 'Saved!' : 'Save & Continue'),
            ),
          ),
          SizedBox(height: 24),
          if (entries.isNotEmpty) ...[
            Text('Previous Entries', style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
            SizedBox(height: 12),
            ...entries.map((e) => buildEntryCard(e)).toList(),
          ],
        ],
      ),
    );
  }

  Widget buildEntryCard(Map<String, String> entry) {
    return Container(
      margin: EdgeInsets.only(bottom: 12),
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(color: Color(0xFF2D2B55), borderRadius: BorderRadius.circular(12)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(entry['date'] ?? '', style: TextStyle(color: Colors.white54, fontSize: 12)),
          SizedBox(height: 4),
          Text(entry['prompt'] ?? '', style: TextStyle(color: Color(0xFF9B59B6), fontSize: 13)),
          SizedBox(height: 8),
          Text(entry['entry'] ?? '', style: TextStyle(color: Colors.white70)),
        ],
      ),
    );
  }
}