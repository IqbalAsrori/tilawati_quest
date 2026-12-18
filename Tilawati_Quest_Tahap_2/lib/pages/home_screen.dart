import 'package:flutter/material.dart';

import '../services/history_service.dart';
import '../services/preferences_service.dart';
import 'audio_screen.dart';
import 'history_screen.dart';
import 'materi_screen.dart';
import 'profile_screen.dart';
import 'quiz_level_screen.dart';
import 'statistics_screen.dart';
import 'target_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final _preferences = PreferencesService();
  final _history = HistoryService();
  String _name = '';
  int _target = 1;
  int _todayCount = 0;
  int _totalQuiz = 0;
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    _loadDashboard();
  }

  Future<void> _loadDashboard() async {
    try {
      final values = await Future.wait([
        _preferences.loadName(),
        _preferences.loadDailyTarget(),
        _history.loadHistory(),
      ]);
      final name = values[0] as String;
      final target = values[1] as int;
      final rows = values[2] as List<Map<String, dynamic>>;
      final now = DateTime.now();
      final today = rows.where((row) {
        final date = DateTime.tryParse('${row['date']}')?.toLocal();
        return date != null && date.year == now.year &&
            date.month == now.month && date.day == now.day;
      }).length;
      if (!mounted) return;
      setState(() {
        _name = name;
        _target = target;
        _todayCount = today;
        _totalQuiz = rows.length;
        _loading = false;
      });
    } catch (_) {
      if (mounted) setState(() => _loading = false);
    }
  }

  Future<void> _open(Widget page) async {
    await Navigator.push(context, MaterialPageRoute(builder: (_) => page));
    if (mounted) await _loadDashboard();
  }

  @override
  Widget build(BuildContext context) {
    final progress = (_todayCount / _target).clamp(0.0, 1.0).toDouble();
    return Scaffold(
      appBar: AppBar(
        title: const Text('Tilawati Quest', style: TextStyle(fontWeight: FontWeight.bold)),
        actions: [
          IconButton(
            tooltip: 'Profil',
            onPressed: () => _open(const ProfileScreen()),
            icon: const Icon(Icons.account_circle_outlined),
          ),
        ],
      ),
      body: RefreshIndicator(
        onRefresh: _loadDashboard,
        child: ListView(
          padding: const EdgeInsets.fromLTRB(16, 18, 16, 28),
          children: [
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [Color(0xFF087F70), Color(0xFF31A58F)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(22),
              ),
              child: Row(children: [
                Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Text(_name.isEmpty ? 'Assalamu’alaikum!' : 'Assalamu’alaikum, $_name!',
                      style: const TextStyle(color: Colors.white, fontSize: 19, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 8),
                  const Text('Yuk lanjutkan perjalanan belajar Tilawati hari ini.',
                      style: TextStyle(color: Colors.white, height: 1.35)),
                  const SizedBox(height: 14),
                  FilledButton.tonalIcon(
                    onPressed: () => _open(const QuizLevelScreen()),
                    icon: const Icon(Icons.play_arrow),
                    label: const Text('Mulai belajar'),
                  ),
                ])),
                const SizedBox(width: 10),
                const Icon(Icons.menu_book_rounded, size: 76, color: Colors.white70),
              ]),
            ),
            const SizedBox(height: 18),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Row(children: [
                    const Icon(Icons.flag_outlined, color: Color(0xFF087F70)),
                    const SizedBox(width: 8),
                    const Expanded(child: Text('Target belajar hari ini', style: TextStyle(fontWeight: FontWeight.bold))),
                    Text('$_todayCount/$_target quiz', style: const TextStyle(fontWeight: FontWeight.bold)),
                  ]),
                  const SizedBox(height: 12),
                  LinearProgressIndicator(value: _loading ? null : progress, minHeight: 9,
                      borderRadius: BorderRadius.circular(8)),
                  const SizedBox(height: 8),
                  Text(_todayCount >= _target ? 'Target harian tercapai. Pertahankan!' : 'Selesaikan ${_target - _todayCount} quiz lagi.',
                      style: Theme.of(context).textTheme.bodySmall),
                  Align(alignment: Alignment.centerRight, child: TextButton(
                    onPressed: () => _open(const TargetScreen()),
                    child: const Text('Atur target'),
                  )),
                ]),
              ),
            ),
            const SizedBox(height: 8),
            Row(children: [
              Expanded(child: _summaryCard('Total quiz', _loading ? '—' : '$_totalQuiz', Icons.quiz_outlined)),
              const SizedBox(width: 10),
              Expanded(child: _summaryCard('Quiz hari ini', _loading ? '—' : '$_todayCount', Icons.today_outlined)),
            ]),
            const SizedBox(height: 22),
            const Text('Menu pembelajaran', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 12),
            GridView.count(
              crossAxisCount: 2,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              mainAxisSpacing: 12,
              crossAxisSpacing: 12,
              childAspectRatio: 1.55,
              children: [
                _menuTile('Materi Tilawati', 'Baca materi PDF', Icons.menu_book, () => _open(const MateriScreen())),
                _menuTile('Quiz', 'Uji pemahaman', Icons.quiz, () => _open(const QuizLevelScreen())),
                _menuTile('Riwayat Quiz', 'Lihat hasil sebelumnya', Icons.history, () => _open(const HistoryScreen())),
                _menuTile('Statistik', 'Pantau perkembangan', Icons.bar_chart, () => _open(const StatisticsScreen())),
                _menuTile('Audio', 'Dengarkan bacaan', Icons.headphones, () => _open(const AudioScreen())),
                _menuTile('Profil', 'Atur data pengguna', Icons.person, () => _open(const ProfileScreen())),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _summaryCard(String title, String value, IconData icon) => Card(
    child: Padding(
      padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 14),
      child: Row(children: [
        Icon(icon, color: const Color(0xFF087F70), size: 28),
        const SizedBox(width: 10),
        Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(value, style: const TextStyle(fontSize: 21, fontWeight: FontWeight.bold)),
          Text(title, style: const TextStyle(fontSize: 12, color: Colors.black54)),
        ])),
      ]),
    ),
  );

  Widget _menuTile(String title, String subtitle, IconData icon, VoidCallback onTap) =>
      Card(clipBehavior: Clip.antiAlias, child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(13),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, mainAxisAlignment: MainAxisAlignment.center, children: [
            Icon(icon, color: const Color(0xFF087F70), size: 29),
            const SizedBox(height: 8),
            Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
            Text(subtitle, maxLines: 1, overflow: TextOverflow.ellipsis,
                style: const TextStyle(fontSize: 11, color: Colors.black54)),
          ]),
        ),
      ));
}
