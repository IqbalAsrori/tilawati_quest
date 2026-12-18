

import 'dart:async';
import 'package:flutter/material.dart';
import '../database/app_database.dart';

class QuizScreen extends StatefulWidget {
  final String examType;

  const QuizScreen({
    super.key,
    required this.examType,
  });

  @override
  State<QuizScreen> createState() => _QuizScreenState();
}

class _QuizScreenState extends State<QuizScreen> {
  List<Map<String, dynamic>> questions = [];

  int currentIndex = 0;
  int correctCount = 0;
  int secondsLeft = 600;

  String? selectedAnswer;

  bool loading = true;
  bool finished = false;

  Timer? timer;

  @override

  Future<void> loadQuestions() async {
    final data = await AppDatabase.getQuestions();

    if (!mounted) return;

    // Acak urutan soal
    data.shuffle();

    final shuffledQuestions = <Map<String, dynamic>>[];

    for (final original in data) {
      final question = Map<String, dynamic>.from(original);

      final options = [
        {'key': 'A', 'text': question['option_a']},
        {'key': 'B', 'text': question['option_b']},
        {'key': 'C', 'text': question['option_c']},
        {'key': 'D', 'text': question['option_d']},
      ];

      // Simpan jawaban benar sebelum pilihan diacak
      final correctOriginal = question['correct_answer'].toString();

      // Acak pilihan jawaban
      options.shuffle();

      const labels = ['A', 'B', 'C', 'D'];

      String newCorrectAnswer = '';

      for (int i = 0; i < options.length; i++) {
        question['option_${labels[i].toLowerCase()}'] =
        options[i]['text'];

        if (options[i]['key'] == correctOriginal) {
          newCorrectAnswer = labels[i];
        }
      }

      // Perbarui kunci jawaban sesuai posisi baru
      question['correct_answer'] = newCorrectAnswer;

      shuffledQuestions.add(question);
    }

    setState(() {
      questions = shuffledQuestions;
      loading = false;
    });

    if (questions.isEmpty) return;

    timer = Timer.periodic(
      const Duration(seconds: 1),
          (timer) {
        if (!mounted || finished) {
          timer.cancel();
          return;
        }

        if (secondsLeft <= 1) {
          timer.cancel();
          submitQuiz();
        } else {
          setState(() => secondsLeft--);
        }
      },
    );
  }


  String get formattedTime {
    final minutes = secondsLeft ~/ 60;
    final seconds = secondsLeft % 60;

    return '${minutes.toString().padLeft(2, '0')}:'
        '${seconds.toString().padLeft(2, '0')}';
  }

  Future<void> submitQuiz() async {
    if (finished || questions.isEmpty) return;

    timer?.cancel();

    final score = (correctCount * 100 / questions.length).round();

    setState(() {
      finished = true;
    });

    await AppDatabase.saveResult(
      examType: widget.examType,
      score: score,
      totalQuestions: questions.length,
    );

    if (!mounted) return;

    await showDialog(
      context: context,
      barrierDismissible: false,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Ujian Selesai! 🎉'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(
              Icons.emoji_events,
              color: Colors.amber,
              size: 65,
            ),
            const SizedBox(height: 15),
            Text(
              '$score',
              style: const TextStyle(
                fontSize: 45,
                fontWeight: FontWeight.bold,
                color: Color(0xFF087F5B),
              ),
            ),
            const Text('Nilai Kamu'),
            const SizedBox(height: 10),
            Text(
              'Jawaban benar: $correctCount dari ${questions.length}',
            ),
            const SizedBox(height: 8),
            Text('XP diperoleh: ${(score ~/ 10) * 2}'),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(dialogContext);
              Navigator.pop(context);
            },
            child: const Text('Selesai'),
          ),
        ],
      ),
    );
  }

  void nextQuestion() {
    if (selectedAnswer == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Pilih jawaban terlebih dahulu!'),
        ),
      );
      return;
    }

    final correctAnswer =
    questions[currentIndex]['correct_answer'].toString();

    if (selectedAnswer == correctAnswer) {
      correctCount++;
    }

    if (currentIndex == questions.length - 1) {
      submitQuiz();
    } else {
      setState(() {
        currentIndex++;
        selectedAnswer = null;
      });
    }
  }

  @override
  void dispose() {
    timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (loading) {
      return const Scaffold(
        body: Center(child: CircularProgressIndicator()),
      );
    }

    if (questions.isEmpty) {
      return Scaffold(
        appBar: AppBar(title: const Text('Ujian')),
        body: const Center(
          child: Text('Belum ada soal tersedia.'),
        ),
      );
    }

    final question = questions[currentIndex];

    final options = {
      'A': question['option_a'],
      'B': question['option_b'],
      'C': question['option_c'],
      'D': question['option_d'],
    };

    return Scaffold(
      appBar: AppBar(
        title: Text(widget.examType),
        backgroundColor: const Color(0xFF087F5B),
        foregroundColor: Colors.white,
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Soal ${currentIndex + 1}/${questions.length}',
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Row(
                  children: [
                    const Icon(
                      Icons.timer,
                      color: Colors.red,
                    ),
                    const SizedBox(width: 5),
                    Text(
                      formattedTime,
                      style: const TextStyle(
                        color: Colors.red,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ],
            ),

            const SizedBox(height: 15),

            LinearProgressIndicator(
              value: (currentIndex + 1) / questions.length,
              color: const Color(0xFF087F5B),
              minHeight: 8,
              borderRadius: BorderRadius.circular(10),
            ),

            const SizedBox(height: 30),

            Container(
              padding: const EdgeInsets.all(22),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'PERTANYAAN',
                    style: TextStyle(
                      color: Color(0xFF087F5B),
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 18),
                  Text(
                    question['question'].toString(),
                    style: const TextStyle(
                      fontSize: 19,
                      fontWeight: FontWeight.bold,
                      height: 1.5,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 22),

            ...options.entries.map((option) {
              final isSelected = selectedAnswer == option.key;

              return Container(
                margin: const EdgeInsets.only(bottom: 12),
                child: InkWell(
                  borderRadius: BorderRadius.circular(14),
                  onTap: () {
                    setState(() {
                      selectedAnswer = option.key;
                    });
                  },
                  child: Container(
                    padding: const EdgeInsets.all(17),
                    decoration: BoxDecoration(
                      color: isSelected
                          ? const Color(0xFFE0F2E9)
                          : Colors.white,
                      borderRadius: BorderRadius.circular(14),
                      border: Border.all(
                        color: isSelected
                            ? const Color(0xFF087F5B)
                            : Colors.grey.shade300,
                        width: isSelected ? 2 : 1,
                      ),
                    ),
                    child: Row(
                      children: [
                        CircleAvatar(
                          radius: 16,
                          backgroundColor: isSelected
                              ? const Color(0xFF087F5B)
                              : Colors.grey.shade200,
                          child: Text(
                            option.key,
                            style: TextStyle(
                              color: isSelected
                                  ? Colors.white
                                  : Colors.black87,
                            ),
                          ),
                        ),
                        const SizedBox(width: 14),
                        Expanded(
                          child: Text(
                            option.value.toString(),
                            style: const TextStyle(fontSize: 15),
                          ),
                        ),
                        if (isSelected)
                          const Icon(
                            Icons.check_circle,
                            color: Color(0xFF087F5B),
                          ),
                      ],
                    ),
                  ),
                ),
              );
            }),

            const SizedBox(height: 20),

            ElevatedButton(
              onPressed: selectedAnswer == null
                  ? null
                  : nextQuestion,
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF087F5B),
                foregroundColor: Colors.white,
                padding: const EdgeInsets.all(17),
              ),
              child: Text(
                currentIndex == questions.length - 1
                    ? 'Selesaikan Ujian'
                    : 'Soal Berikutnya',
              ),
            ),
          ],
        ),
      ),
    );
  }
}
