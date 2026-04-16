import 'package:flutter/material.dart';
import '../services/fake_db.dart';

class TimetableScreen extends StatelessWidget {
  const TimetableScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Timetable")),
      body: ListView(
        children: FakeDB.timetable
            .map((e) => ListTile(title: Text(e)))
            .toList(),
      ),
    );
  }
}