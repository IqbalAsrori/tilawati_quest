import 'package:flutter/material.dart';
import '../services/history_service.dart';

class HistoryScreen extends StatefulWidget {
  const HistoryScreen({super.key});
  @override
  State<HistoryScreen> createState() => _HistoryScreenState();
}
class _HistoryScreenState extends State<HistoryScreen> {
  final _service = HistoryService();
  late Future<List<Map<String, dynamic>>> _history;
  @override
  void initState() { super.initState(); _refresh(); }
  void _refresh() => _history = _service.loadHistory();
  String _date(String value) { final d = DateTime.parse(value).toLocal(); return '${d.day.toString().padLeft(2, '0')}/${d.month.toString().padLeft(2, '0')}/${d.year} ${d.hour.toString().padLeft(2, '0')}:${d.minute.toString().padLeft(2, '0')}'; }
  Future<void> _clear() async {
    final ok = await showDialog<bool>(context: context, builder: (context) => AlertDialog(title: const Text('Hapus semua riwayat?'), content: const Text('Tindakan ini tidak dapat dibatalkan.'), actions: [TextButton(onPressed: () => Navigator.pop(context, false), child: const Text('Batal')), FilledButton(onPressed: () => Navigator.pop(context, true), child: const Text('Hapus'))]));
    if (ok == true) { await _service.clearHistory(); setState(_refresh); }
  }
  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('Riwayat Quiz'), backgroundColor: Colors.teal, foregroundColor: Colors.white, actions: [IconButton(onPressed: _clear, tooltip: 'Hapus riwayat', icon: const Icon(Icons.delete_outline))]),
    body: FutureBuilder<List<Map<String, dynamic>>>(future: _history, builder: (context, snapshot) {
      if (snapshot.connectionState == ConnectionState.waiting) return const Center(child: CircularProgressIndicator());
      if (snapshot.hasError) return const Center(child: Text('Riwayat belum dapat dibaca. Coba muat ulang aplikasi.'));
      final items = snapshot.data ?? [];
      if (items.isEmpty) return const Center(child: Column(mainAxisSize: MainAxisSize.min, children: [Icon(Icons.history, size: 64, color: Colors.grey), SizedBox(height: 12), Text('Belum ada riwayat quiz.') ]));
      return RefreshIndicator(onRefresh: () async => setState(_refresh), child: ListView.builder(padding: const EdgeInsets.all(12), itemCount: items.length, itemBuilder: (context, index) {
        final item = items[index];
        return Card(child: ListTile(leading: CircleAvatar(backgroundColor: Colors.teal.shade50, child: Text('${item['score']}')), title: Text('${item['levelName']} • ${item['score']}'), subtitle: Text('${item['userName'].toString().isEmpty ? 'Pengguna' : item['userName']}\nBenar ${item['correct']} dari ${item['total']} soal • ${_date(item['date'])}'), isThreeLine: true, trailing: const Icon(Icons.chevron_right)));
      }));
    }),
  );
}
