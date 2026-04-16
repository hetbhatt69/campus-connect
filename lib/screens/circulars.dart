import 'package:flutter/material.dart';
import '../services/fake_db.dart';

class CircularScreen extends StatelessWidget {
  const CircularScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Circulars")),
      body: ListView(
        children: FakeDB.circulars
            .map((e) => ListTile(title: Text(e)))
            .toList(),
      ),
    );
  }
}