import 'package:flutter/material.dart';
import '../services/fake_db.dart';

class MarksScreen extends StatelessWidget {
  const MarksScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Marks")),
      body: ListView.builder(
        itemCount: FakeDB.marks.length,
        itemBuilder: (_, i) {
          return ListTile(
            title: Text(FakeDB.marks[i]["subject"]),
            trailing: Text("${FakeDB.marks[i]["marks"]}"),
          );
        },
      ),
    );
  }
}