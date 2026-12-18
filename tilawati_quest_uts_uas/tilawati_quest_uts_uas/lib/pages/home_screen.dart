import 'package:flutter/material.dart';
import 'materi_screen.dart';
import 'quiz_level_screen.dart';
import 'history_screen.dart';
import 'profile_screen.dart';
import '../services/preferences_service.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});
  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final _preferences = PreferencesService();
  String _userName = 'Teman Tilawati';

  @override
  void initState() {
    super.initState();
    _loadName();
  }

  Future<void> _loadName() async {
    final name = await _preferences.getUserName();
    if (mounted) setState(() => _userName = name);
  }

  Widget _menuButton(String title, IconData icon, Color color, VoidCallback onTap) {
    return SizedBox(
      width: double.infinity, height: 58,
      child: ElevatedButton.icon(
        onPressed: onTap, icon: Icon(icon),
        label: Text(title, style: const TextStyle(fontSize: 17, fontWeight: FontWeight.w600)),
        style: ElevatedButton.styleFrom(
          backgroundColor: color, foregroundColor: Colors.white,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Tilawati Quest'),
        actions: [
          IconButton(
            tooltip: 'Profil',
            icon: const Icon(Icons.account_circle_outlined),
            onPressed: () async {
              await Navigator.push(context, MaterialPageRoute(builder: (_) => const ProfileScreen()));
              _loadName();
            },
          ),
        ],
      ),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Column(
            children: [
              Image.asset('assets/ngaji.png', height: 210, fit: BoxFit.contain),
              const SizedBox(height: 18),
              const Text('Assalamu’alaikum,', style: TextStyle(fontSize: 18)),
              const SizedBox(height: 4),
              Text(_userName, style: const TextStyle(fontSize: 25, fontWeight: FontWeight.bold, color: Color(0xFF087F75))),
              const SizedBox(height: 8),
              const Text('Ayo belajar mengaji dengan menyenangkan!', textAlign: TextAlign.center),
              const SizedBox(height: 28),
              _menuButton('Materi Pembelajaran', Icons.menu_book, Colors.green.shade700, () {
                Navigator.push(context, MaterialPageRoute(builder: (_) => const MateriScreen()));
              }),
              const SizedBox(height: 13),
              _menuButton('Mulai Quiz', Icons.quiz, Colors.blue.shade700, () {
                Navigator.push(context, MaterialPageRoute(builder: (_) => const QuizLevelScreen()));
              }),
              const SizedBox(height: 13),
              _menuButton('Riwayat Nilai', Icons.history, Colors.deepOrange, () {
                Navigator.push(context, MaterialPageRoute(builder: (_) => const HistoryScreen()));
              }),
            ],
          ),
        ),
      ),
    );
  }
}
