import 'package:flutter/material.dart';
import '../services/dummy_data.dart';

class PreviousDataScreen extends StatelessWidget {
  const PreviousDataScreen({super.key});

  @override
  Widget build(BuildContext context) {
    List<String> history = DummyData.history;

    return Scaffold(
      appBar: AppBar(title: const Text("Previous Temperature")),
      body: ListView.builder(
        itemCount: history.length,
        itemBuilder: (context, index) {
          return ListTile(
            title: Text(history[index]),
          );
        },
      ),
    );
  }
}
