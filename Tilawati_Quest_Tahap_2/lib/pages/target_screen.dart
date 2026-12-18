import 'package:flutter/material.dart';
import '../services/preferences_service.dart';
import '../services/history_service.dart';

class TargetScreen extends StatefulWidget {
  const TargetScreen({super.key});
  @override
  State<TargetScreen> createState() => _TargetScreenState();
}
class _TargetScreenState extends State<TargetScreen> {
  final _prefs = PreferencesService();
  final _history = HistoryService();
  int _target = 1;
  int _today = 0;
  bool _loading = true;
  @override
  void initState() { super.initState(); _load(); }
  Future<void> _load() async {
    final target = await _prefs.loadDailyTarget();
    final rows = await _history.loadHistory();
    final now = DateTime.now();
    final count = rows.where((r) { final parsed = DateTime.tryParse('${r['date']}'); if (parsed == null) return false; final d = parsed.toLocal(); return d.year == now.year && d.month == now.month && d.day == now.day; }).length;
    if (!mounted) return;
    setState(() { _target = target; _today = count; _loading = false; });
  }
  Future<void> _save(int value) async { setState(() => _target = value); await _prefs.saveDailyTarget(value); }
  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('Target Belajar Harian'), backgroundColor: Colors.teal, foregroundColor: Colors.white),
    body: _loading ? const Center(child: CircularProgressIndicator()) : ListView(padding: const EdgeInsets.all(20), children: [
      const Icon(Icons.flag_circle, size: 76, color: Colors.teal), const SizedBox(height: 12),
      const Text('Tetapkan target quiz setiap hari', textAlign: TextAlign.center, style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
      const SizedBox(height: 24), Card(child: Padding(padding: const EdgeInsets.all(20), child: Column(children: [Text('$_today / $_target quiz hari ini', style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold)), const SizedBox(height: 14), LinearProgressIndicator(value: (_today / _target).clamp(0.0, 1.0).toDouble(), minHeight: 12, borderRadius: BorderRadius.circular(8)), const SizedBox(height: 8), Text(_today >= _target ? 'Target harian tercapai. Hebat!' : 'Selesaikan ${_target - _today} quiz lagi untuk mencapai target.')]))),
      const SizedBox(height: 20), Text('Target: $_target quiz per hari', style: const TextStyle(fontWeight: FontWeight.w600)), Slider(value: _target.toDouble(), min: 1, max: 10, divisions: 9, label: '$_target', onChanged: (v) => setState(() => _target = v.round()), onChangeEnd: (v) => _save(v.round())),
      const Text('Progres dihitung dari jumlah quiz yang tersimpan pada riwayat hari ini.', style: TextStyle(color: Colors.black54)),
    ]),
  );
}
