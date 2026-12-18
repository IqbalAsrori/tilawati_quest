import 'package:flutter/material.dart';
import '../services/database_service.dart';

class HistoryScreen extends StatefulWidget {
  const HistoryScreen({super.key});
  @override
  State<HistoryScreen> createState() => _HistoryScreenState();
}

class _HistoryScreenState extends State<HistoryScreen> {
  Future<List<Map<String, Object?>>>? _historyFuture;

  @override
  void initState() {
    super.initState();
    _refresh();
  }

  void _refresh() {
    _historyFuture = DatabaseService.instance.getQuizHistory();
  }

  String _levelName(int level) {
    const names = ['Pra Tilawati', 'Jilid 1', 'Jilid 2', 'Jilid 3', 'Jilid 4', 'Jilid 5', 'Jilid 6', 'Al-Qur’an'];
    return level >= 1 && level <= names.length ? names[level - 1] : 'Level $level';
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('Riwayat Nilai')),
    body: FutureBuilder<List<Map<String, Object?>>>(
      future: _historyFuture,
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(child: CircularProgressIndicator());
        }
        if (snapshot.hasError) {
          return Center(child: Text('Gagal memuat riwayat: ${snapshot.error}'));
        }
        final rows = snapshot.data ?? [];
        if (rows.isEmpty) {
          return const Center(child: Column(mainAxisSize: MainAxisSize.min, children: [
            Icon(Icons.history, size: 70, color: Colors.grey),
            SizedBox(height: 12), Text('Belum ada riwayat kuis.'),
            Text('Selesaikan kuis untuk melihat nilaimu di sini.'),
          ]));
        }
        final average = rows.map((e) => (e['score'] as num).toDouble()).reduce((a, b) => a + b) / rows.length;
        return Column(children: [
          Card(margin: const EdgeInsets.all(14), child: ListTile(
            leading: const Icon(Icons.insights, color: Colors.teal, size: 36),
            title: Text('${rows.length} kuis telah dikerjakan'),
            subtitle: Text('Rata-rata nilai: ${average.toStringAsFixed(1)}'),
          )),
          Expanded(child: ListView.builder(
            itemCount: rows.length,
            itemBuilder: (context, index) {
              final row = rows[index];
              final id = row['id'] as int;
              final date = DateTime.tryParse(row['created_at'] as String)?.toLocal();
              final dateText = date == null ? '-' : '${date.day.toString().padLeft(2, '0')}/${date.month.toString().padLeft(2, '0')}/${date.year} ${date.hour.toString().padLeft(2, '0')}:${date.minute.toString().padLeft(2, '0')}';
              return Card(margin: const EdgeInsets.symmetric(horizontal: 14, vertical: 5), child: ListTile(
                leading: CircleAvatar(child: Text('${row['score'] is num ? (row['score'] as num).toStringAsFixed(0) : 0}')),
                title: Text(_levelName(row['level'] as int), style: const TextStyle(fontWeight: FontWeight.bold)),
                subtitle: Text('Benar ${row['correct']}/${row['total']} • $dateText'),
                trailing: IconButton(icon: const Icon(Icons.delete_outline), onPressed: () async {
                  await DatabaseService.instance.deleteHistory(id);
                  if (mounted) setState(_refresh);
                }),
              ));
            },
          )),
        ]);
      },
    ),
  );
}
