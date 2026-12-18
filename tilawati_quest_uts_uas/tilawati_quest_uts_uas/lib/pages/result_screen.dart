import 'package:flutter/material.dart';
import '../services/database_service.dart';
import 'quiz_level_screen.dart';
import 'history_screen.dart';

class ResultScreen extends StatefulWidget {
  final int correct;
  final int total;
  final int level;

  const ResultScreen({super.key, required this.correct, required this.total, required this.level});

  @override
  State<ResultScreen> createState() => _ResultScreenState();
}

class _ResultScreenState extends State<ResultScreen> {
  bool _saved = false;
  String? _saveError;

  @override
  void initState() {
    super.initState();
    _saveResult();
  }

  Future<void> _saveResult() async {
    try {
      await DatabaseService.instance.saveQuizResult(
        level: widget.level, correct: widget.correct, total: widget.total,
      );
      if (mounted) setState(() => _saved = true);
    } catch (e) {
      if (mounted) setState(() => _saveError = e.toString());
    }
  }

  @override
  Widget build(BuildContext context) {
    final wrong = widget.total - widget.correct;
    final score = widget.total == 0 ? 0.0 : widget.correct / widget.total * 100;
    return Scaffold(
      backgroundColor: Colors.teal.shade50,
      appBar: AppBar(title: const Text('Hasil Quiz')),
      body: Center(child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
          const Icon(Icons.emoji_events, size: 90, color: Colors.orange),
          const SizedBox(height: 18),
          Text('Benar: ${widget.correct}', style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
          Text('Salah: $wrong', style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
          const SizedBox(height: 18),
          Text('Nilai: ${score.toStringAsFixed(1)}', style: const TextStyle(fontSize: 32, fontWeight: FontWeight.bold, color: Colors.teal)),
          const SizedBox(height: 14),
          if (_saved) const Text('Hasil berhasil disimpan ke riwayat.', style: TextStyle(color: Colors.green))
          else if (_saveError != null) Text('Gagal menyimpan: $_saveError', style: const TextStyle(color: Colors.red))
          else const Row(mainAxisAlignment: MainAxisAlignment.center, children: [SizedBox(width: 18, height: 18, child: CircularProgressIndicator(strokeWidth: 2)), SizedBox(width: 10), Text('Menyimpan hasil...')]),
          const SizedBox(height: 30),
          SizedBox(width: double.infinity, child: ElevatedButton.icon(
            onPressed: () => Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => const QuizLevelScreen())),
            icon: const Icon(Icons.refresh), label: const Text('Kembali ke Level Quiz'),
          )),
          const SizedBox(height: 10),
          SizedBox(width: double.infinity, child: OutlinedButton.icon(
            onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const HistoryScreen())),
            icon: const Icon(Icons.history), label: const Text('Lihat Riwayat Nilai'),
          )),
        ]),
      )),
    );
  }
}
