
import 'package:flutter/material.dart';
import 'quiz_level_screen.dart';
import '../services/history_service.dart';
import '../services/preferences_service.dart';

class ResultScreen extends StatefulWidget {
  final int correct;
  final int total;
  final int level;

  const ResultScreen({
    super.key,
    required this.correct,
    required this.total,
    required this.level,
  });

  @override
  State<ResultScreen> createState() => _ResultScreenState();
}

class _ResultScreenState extends State<ResultScreen> {
  bool _saving = true;
  bool _saved = false;

  @override
  void initState() {
    super.initState();
    _saveResult();
  }

  Future<void> _saveResult() async {
    try {
      final prefs = PreferencesService();
      final name = await prefs.loadName();

      await HistoryService().saveResult(
        userName: name,
        level: widget.level,
        correct: widget.correct,
        total: widget.total,
      );

      if (!mounted) return;

      setState(() {
        _saved = true;
        _saving = false;
      });
    } catch (e) {
      if (!mounted) return;

      setState(() {
        _saved = false;
        _saving = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final wrong = (widget.total - widget.correct).clamp(0, widget.total);
    final score = widget.total <= 0
        ? 0.0
        : (widget.correct / widget.total) * 100;

    return Scaffold(
      backgroundColor: Colors.teal.shade50,
      appBar: AppBar(
        title: const Text('Hasil Quiz'),
        backgroundColor: Colors.teal,
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(
                Icons.emoji_events_rounded,
                color: Colors.orange,
                size: 85,
              ),
              const SizedBox(height: 16),

              const Text(
                'Quiz Selesai!',
                style: TextStyle(
                  fontSize: 26,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 24),

              Text(
                'Benar: ${widget.correct}',
                style: const TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),

              Text(
                'Salah: $wrong',
                style: const TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 20),

              Text(
                'Nilai: ${score.toStringAsFixed(1)}',
                style: const TextStyle(
                  fontSize: 32,
                  fontWeight: FontWeight.bold,
                  color: Colors.teal,
                ),
              ),

              const SizedBox(height: 24),

              if (_saving)
                const Column(
                  children: [
                    CircularProgressIndicator(),
                    SizedBox(height: 10),
                    Text('Menyimpan hasil quiz...'),
                  ],
                )
              else
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      _saved ? Icons.check_circle : Icons.warning,
                      color: _saved ? Colors.green : Colors.red,
                    ),
                    const SizedBox(width: 8),
                    Text(
                      _saved
                          ? 'Hasil berhasil disimpan'
                          : 'Hasil gagal disimpan',
                      style: TextStyle(
                        color: _saved ? Colors.green : Colors.red,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),

              const SizedBox(height: 35),

              ElevatedButton.icon(
                onPressed: _saving
                    ? null
                    : () {
                  Navigator.pushAndRemoveUntil(
                    context,
                    MaterialPageRoute(
                      builder: (_) => const QuizLevelScreen(),
                    ),
                        (route) => false,
                  );
                },
                icon: const Icon(Icons.arrow_back),
                label: const Text('Kembali ke Level Quiz'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.orange,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 30,
                    vertical: 15,
                  ),
                ),
              ),

              if (!_saving && !_saved)
                TextButton(
                  onPressed: _saveResult,
                  child: const Text('Coba simpan kembali'),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
