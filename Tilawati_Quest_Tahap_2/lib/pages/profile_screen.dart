import 'package:flutter/material.dart';
import '../services/preferences_service.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});
  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _preferences = PreferencesService();
  int _level = 1;
  bool _loading = true;

  @override
  void initState() { super.initState(); _load(); }
  Future<void> _load() async {
    final name = await _preferences.loadName();
    final level = await _preferences.loadLastLevel();
    if (!mounted) return;
    setState(() { _nameController.text = name; _level = level; _loading = false; });
  }
  Future<void> _save() async {
    if (!_formKey.currentState!.validate()) return;
    try {
      await _preferences.saveName(_nameController.text);
      await _preferences.saveLastLevel(_level);
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Profil berhasil disimpan.')),
      );
    } catch (_) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Profil belum dapat disimpan. Coba lagi.')),
      );
    }
  }
  @override
  void dispose() { _nameController.dispose(); super.dispose(); }

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('Profil Pengguna'), backgroundColor: Colors.teal, foregroundColor: Colors.white),
    body: _loading ? const Center(child: CircularProgressIndicator()) : Padding(
      padding: const EdgeInsets.all(20), child: Form(key: _formKey, child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
        const CircleAvatar(radius: 42, child: Icon(Icons.person, size: 48)),
        const SizedBox(height: 24),
        TextFormField(controller: _nameController, decoration: const InputDecoration(labelText: 'Nama pengguna', border: OutlineInputBorder(), prefixIcon: Icon(Icons.person_outline)), validator: (v) => (v == null || v.trim().isEmpty) ? 'Nama tidak boleh kosong' : null),
        const SizedBox(height: 18),
        DropdownButtonFormField<int>(value: _level, decoration: const InputDecoration(labelText: 'Level belajar terakhir', border: OutlineInputBorder()), items: List.generate(8, (i) => DropdownMenuItem(value: i + 1, child: Text(i == 0 ? 'Pra Tilawati' : i == 7 ? 'Al-Qur’an' : 'Jilid $i'))), onChanged: (v) => setState(() => _level = v ?? 1)),
        const SizedBox(height: 24),
        FilledButton.icon(onPressed: _save, icon: const Icon(Icons.save), label: const Text('Simpan Profil')),
        const SizedBox(height: 12),
        const Text('Data profil disimpan secara lokal menggunakan Shared Preferences.', style: TextStyle(color: Colors.black54)),
      ])),
    ),
  );
}
