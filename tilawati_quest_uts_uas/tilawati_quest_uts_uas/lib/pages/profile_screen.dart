import 'package:flutter/material.dart';
import '../services/preferences_service.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});
  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  final _controller = TextEditingController();
  final _service = PreferencesService();
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    _controller.text = await _service.getUserName();
    if (mounted) setState(() => _loading = false);
  }

  Future<void> _save() async {
    final name = _controller.text.trim();
    if (name.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Nama tidak boleh kosong.')));
      return;
    }
    await _service.saveUserName(name);
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Nama berhasil disimpan.')));
    Navigator.pop(context);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('Profil Pengguna')),
    body: _loading ? const Center(child: CircularProgressIndicator()) : Padding(
      padding: const EdgeInsets.all(20),
      child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
        const Icon(Icons.account_circle, size: 100, color: Color(0xFF087F75)),
        const SizedBox(height: 20),
        const Text('Nama pengguna'),
        const SizedBox(height: 8),
        TextField(controller: _controller, decoration: const InputDecoration(border: OutlineInputBorder(), hintText: 'Masukkan nama')),
        const SizedBox(height: 18),
        ElevatedButton(onPressed: _save, child: const Text('Simpan Profil')),
      ]),
    ),
  );
}
