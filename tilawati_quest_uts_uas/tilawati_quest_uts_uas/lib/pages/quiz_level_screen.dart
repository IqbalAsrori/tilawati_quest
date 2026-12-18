import 'package:flutter/material.dart';
import 'quiz_screen.dart';

class QuizLevelScreen extends StatelessWidget {
  const QuizLevelScreen({super.key});

  final List<String> levels = const [
    'Pra Tilawati',
    'Jilid 1',
    'Jilid 2',
    'Jilid 3',
    'Jilid 4',
    'Jilid 5',
    'Jilid 6',
    'Al-Qur’an',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Pilih Level Quiz"),
        centerTitle: true,
        backgroundColor: Colors.teal,
      ),
      body: ListView.builder(
        itemCount: levels.length,
        itemBuilder: (context, index) {
          return Card(
            margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: ListTile(
              title: Text(levels[index]),
              trailing: const Icon(Icons.arrow_forward_ios),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => QuizScreen(level: index + 1),
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}
