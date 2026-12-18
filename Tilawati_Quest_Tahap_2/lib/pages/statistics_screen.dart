import 'package:flutter/material.dart';
import '../services/history_service.dart';

class StatisticsScreen extends StatefulWidget {
  const StatisticsScreen({super.key});
  @override
  State<StatisticsScreen> createState() => _StatisticsScreenState();
}
class _StatisticsScreenState extends State<StatisticsScreen> {
  final _service = HistoryService();
  late Future<List<Map<String, dynamic>>> _future;
  @override
  void initState() { super.initState(); _future = _service.loadHistory(); }
  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('Statistik Belajar'), backgroundColor: Colors.teal, foregroundColor: Colors.white),
    body: FutureBuilder<List<Map<String, dynamic>>>(future: _future, builder: (context, snapshot) {
      if (snapshot.connectionState == ConnectionState.waiting) return const Center(child: CircularProgressIndicator());
      final rows = snapshot.data ?? [];
      final scores = rows.map((e) => (e['score'] as num).toDouble()).toList();
      final average = scores.isEmpty ? 0.0 : scores.reduce((a, b) => a + b) / scores.length;
      final best = scores.isEmpty ? 0.0 : scores.reduce((a, b) => a > b ? a : b);
      final lastSeven = rows.take(7).toList().reversed.toList();
      return ListView(padding: const EdgeInsets.all(16), children: [
        Row(children: [Expanded(child: _metric('Total Quiz', '${rows.length}', Icons.quiz)), const SizedBox(width: 10), Expanded(child: _metric('Rata-rata', '${average.toStringAsFixed(0)}', Icons.analytics)), const SizedBox(width: 10), Expanded(child: _metric('Terbaik', '${best.toStringAsFixed(0)}', Icons.emoji_events))]),
        const SizedBox(height: 24), const Text('Perkembangan 7 Quiz Terakhir', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)), const SizedBox(height: 16),
        if (lastSeven.isEmpty) const Padding(padding: EdgeInsets.all(30), child: Text('Belum ada data. Kerjakan quiz untuk melihat statistik.', textAlign: TextAlign.center)) else SizedBox(height: 210, child: Row(crossAxisAlignment: CrossAxisAlignment.end, children: [for (var i = 0; i < lastSeven.length; i++) Expanded(child: Padding(padding: const EdgeInsets.symmetric(horizontal: 4), child: Column(mainAxisAlignment: MainAxisAlignment.end, children: [Text('${lastSeven[i]['score']}', style: const TextStyle(fontSize: 11)), const SizedBox(height: 4), Container(height: (lastSeven[i]['score'] as num).toDouble().clamp(4, 160).toDouble(), decoration: BoxDecoration(color: Colors.teal, borderRadius: BorderRadius.circular(6))), const SizedBox(height: 6), Text('${i + 1}', style: const TextStyle(color: Colors.black54))])))])),
        const SizedBox(height: 12), const Text('Grafik menunjukkan nilai quiz dari data riwayat lokal. Nilai berada pada rentang 0–100.', style: TextStyle(color: Colors.black54)),
      ]);
    }),
  );
  Widget _metric(String label, String value, IconData icon) => Card(child: Padding(padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 8), child: Column(children: [Icon(icon, color: Colors.teal), const SizedBox(height: 8), Text(value, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 22)), Text(label, textAlign: TextAlign.center, style: const TextStyle(fontSize: 12))])));
}
