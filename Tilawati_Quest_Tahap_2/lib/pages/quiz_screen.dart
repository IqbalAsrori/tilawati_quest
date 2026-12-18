import 'dart:async';
import 'package:flutter/material.dart';
import '../data/question_data.dart';
import 'result_screen.dart';
import '../models/question.dart';
import '../services/preferences_service.dart';


class QuizScreen extends StatefulWidget {
  final int level; // level quiz (1 = pra tilawati, 2 = jilid 1, dst)
  const QuizScreen({super.key, required this.level});

  @override
  State<QuizScreen> createState() => _QuizScreenState();
}

class _QuizScreenState extends State<QuizScreen> {
  late List<Question> questions;
  int currentIndex = 0;
  int correctAnswers = 0;
  bool answered = false;
  String? selectedOption;

  @override
  void initState() {
    super.initState();
    questions = getQuestionsByLevel(widget.level);
    unawaited(PreferencesService().saveLastLevel(widget.level));
  }

  void checkAnswer(String option) {
    if (answered) return; // supaya tidak bisa klik dua kali
    setState(() {
      answered = true;
      selectedOption = option;
      if (option == questions[currentIndex].answer) {
        correctAnswers++;
      }
    });
  }

  void nextQuestion() {
    if (currentIndex < questions.length - 1) {
      setState(() {
        currentIndex++;
        answered = false;
        selectedOption = null;
      });
    } else {
      // pindah ke halaman hasil
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (_) => ResultScreen(
            correct: correctAnswers,
            total: questions.length,
            level: widget.level,
          ),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    if (questions.isEmpty) {
      return Scaffold(
        appBar: AppBar(title: const Text("Quiz")),
        body: const Center(
          child: Text(
            "Belum ada soal untuk level ini 😅",
            style: TextStyle(fontSize: 18),
          ),
        ),
      );
    }

    final currentQuestion = questions[currentIndex];

    return Scaffold(
      appBar: AppBar(
        title: Text("Level ${widget.level}"),
        backgroundColor: Colors.teal,
        centerTitle: true,
      ),
      backgroundColor: Colors.teal.shade50,
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Nomor Soal
            Text(
              "Soal ${currentIndex + 1} dari ${questions.length}",
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 20),

            // Teks Soal
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
                boxShadow: [
                  BoxShadow(
                    color: Colors.grey.withOpacity(0.3),
                    blurRadius: 5,
                    offset: const Offset(0, 3),
                  ),
                ],
              ),
              child: Text(
                currentQuestion.text,
                style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w600),
              ),
            ),
            const SizedBox(height: 30),

            // Pilihan Jawaban
            ...currentQuestion.options.map((option) {
              bool isCorrect = option == currentQuestion.answer;
              Color color = Colors.white;
              if (answered) {
                if (option == selectedOption) {
                  color = isCorrect ? Colors.green.shade200 : Colors.red.shade200;
                } else if (isCorrect) {
                  color = Colors.green.shade100;
                }
              }

              return Container(
                margin: const EdgeInsets.symmetric(vertical: 6),
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: color,
                    foregroundColor: Colors.black,
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  onPressed: () => checkAnswer(option),
                  child: Text(option, style: const TextStyle(fontSize: 18)),
                ),
              );
            }),

            const Spacer(),

            // Tombol berikutnya
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: answered ? Colors.teal : Colors.grey,
                padding: const EdgeInsets.symmetric(vertical: 14),
              ),
              onPressed: answered ? nextQuestion : null,
              child: Text(
                currentIndex < questions.length - 1 ? "Soal Berikutnya" : "Lihat Hasil",
                style: const TextStyle(fontSize: 18, color: Colors.white),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
