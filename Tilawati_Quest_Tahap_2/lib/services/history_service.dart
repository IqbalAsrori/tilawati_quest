import 'dart:convert';
import 'dart:io';

import 'package:path_provider/path_provider.dart';

/// Menyimpan riwayat quiz dalam berkas JSON di direktori dokumen aplikasi.
/// Semua operasi I/O dibuat asynchronous agar tidak memblokir UI.
class HistoryService {
  Future<File> _historyFile() async {
    final directory = await getApplicationDocumentsDirectory();
    return File('${directory.path}/tilawati_quiz_history.json');
  }

  Future<List<Map<String, dynamic>>> loadHistory() async {
    final file = await _historyFile();
    if (!await file.exists()) return <Map<String, dynamic>>[];

    try {
      final content = await file.readAsString();
      if (content.trim().isEmpty) return <Map<String, dynamic>>[];
      final decoded = jsonDecode(content);
      if (decoded is! List) return <Map<String, dynamic>>[];

      final history = <Map<String, dynamic>>[];
      for (final entry in decoded) {
        if (entry is! Map) continue;
        final item = Map<String, dynamic>.from(entry);
        final date = DateTime.tryParse('${item['date'] ?? ''}');
        final score = item['score'];
        final correct = item['correct'];
        final total = item['total'];
        if (date == null || score is! num || correct is! num || total is! num) {
          continue;
        }
        history.add(item);
      }
      history.sort((a, b) {
        final dateA = DateTime.tryParse('${a['date']}') ?? DateTime(1970);
        final dateB = DateTime.tryParse('${b['date']}') ?? DateTime(1970);
        return dateB.compareTo(dateA);
      });
      return history;
    } on FormatException {
      return <Map<String, dynamic>>[];
    } on FileSystemException {
      return <Map<String, dynamic>>[];
    }
  }

  Future<void> saveResult({
    required String userName,
    required int level,
    required int correct,
    required int total,
  }) async {
    final file = await _historyFile();
    final history = await loadHistory();
    final levelName = switch (level) {
      1 => 'Pra Tilawati',
      8 => 'Al-Qur’an',
      _ => 'Jilid ${level - 1}',
    };

    history.add({
      'id': DateTime.now().microsecondsSinceEpoch.toString(),
      'userName': userName,
      'level': level,
      'levelName': levelName,
      'correct': correct,
      'total': total,
      'score': total <= 0 ? 0 : (correct / total * 100).round(),
      'date': DateTime.now().toIso8601String(),
    });

    // Tulis ke berkas sementara terlebih dahulu agar berkas utama tidak
    // langsung terpotong bila proses penulisan terhenti di tengah jalan.
    final temporary = File('${file.path}.tmp');
    await temporary.writeAsString(jsonEncode(history), flush: true);
    if (await file.exists()) await file.delete();
    await temporary.rename(file.path);
  }

  Future<void> clearHistory() async {
    final file = await _historyFile();
    if (await file.exists()) await file.delete();
  }
}
