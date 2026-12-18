import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/material.dart';

class AudioScreen extends StatefulWidget {
  const AudioScreen({super.key});
  @override
  State<AudioScreen> createState() => _AudioScreenState();
}
class _AudioScreenState extends State<AudioScreen> {
  final AudioPlayer _player = AudioPlayer();
  int? _playing;
  bool _isPlaying = false;
  final List<Map<String, String>> _tracks = const [
    {'title': 'Al-Fatihah', 'subtitle': 'Surah pembuka • Mishary Alafasy', 'url': 'https://everyayah.com/data/Alafasy_128kbps/001001.mp3'},
    {'title': 'Al-Ikhlas', 'subtitle': 'Surah Al-Ikhlas • Mishary Alafasy', 'url': 'https://everyayah.com/data/Alafasy_128kbps/112001.mp3'},
    {'title': 'Al-Falaq', 'subtitle': 'Surah Al-Falaq • Mishary Alafasy', 'url': 'https://everyayah.com/data/Alafasy_128kbps/113001.mp3'},
    {'title': 'An-Nas', 'subtitle': 'Surah An-Nas • Mishary Alafasy', 'url': 'https://everyayah.com/data/Alafasy_128kbps/114001.mp3'},
  ];
  @override
  void initState() { super.initState(); _player.onPlayerComplete.listen((_) { if (mounted) setState(() { _playing = null; _isPlaying = false; }); }); }
  Future<void> _play(int index) async {
    try {
      if (_playing == index && _isPlaying) { await _player.pause(); setState(() => _isPlaying = false); return; }
      if (_playing == index) { await _player.resume(); } else { await _player.stop(); await _player.play(UrlSource(_tracks[index]['url']!)); }
      if (mounted) setState(() { _playing = index; _isPlaying = true; });
    } catch (_) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Audio tidak dapat diputar. Periksa koneksi internet.')));
    }
  }
  @override
  void dispose() { _player.dispose(); super.dispose(); }
  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('Audio Panduan'), backgroundColor: Colors.teal, foregroundColor: Colors.white),
    body: ListView(padding: const EdgeInsets.all(16), children: [
      Container(padding: const EdgeInsets.all(20), decoration: BoxDecoration(color: Colors.teal.shade50, borderRadius: BorderRadius.circular(16)), child: const Column(children: [Icon(Icons.headphones, size: 56, color: Colors.teal), SizedBox(height: 12), Text('Dengarkan Bacaan Al-Qur’an', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 19)), SizedBox(height: 6), Text('Pilih audio surah untuk mendengarkan contoh bacaan.', textAlign: TextAlign.center)])),
      const SizedBox(height: 18), for (var i = 0; i < _tracks.length; i++) Card(child: ListTile(leading: const CircleAvatar(child: Icon(Icons.music_note)), title: Text(_tracks[i]['title']!), subtitle: Text(_tracks[i]['subtitle']!), trailing: IconButton(icon: Icon(_playing == i && _isPlaying ? Icons.pause_circle : Icons.play_circle, color: Colors.teal, size: 34), onPressed: () => _play(i)))),
      const SizedBox(height: 12), const Text('Audio diputar secara streaming dan memerlukan koneksi internet. Sumber audio: EveryAyah.', style: TextStyle(color: Colors.black54, fontSize: 12)),
    ]),
  );
}
