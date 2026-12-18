
import 'package:flutter/material.dart';
import 'database/app_database.dart';
import 'screen/quiz_screen.dart';
import 'dart:io';
import 'package:image_picker/image_picker.dart';
import 'package:path_provider/path_provider.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await AppDatabase.database;

  runApp(const TilawatiQuestApp());
}

class TilawatiQuestApp extends StatelessWidget {
  const TilawatiQuestApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Tilawati Quest',
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF087F5B),
        ),
        scaffoldBackgroundColor: const Color(0xFFF5F8F5),
        fontFamily: 'Roboto',
      ),
      home: const MainScreen(),
    );
  }
}

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int selectedIndex = 0;

  final List<String> titles = [
    'Tilawati Quest',
    'Materi Pembelajaran',
    'Ujian',
    'Profil Saya',
  ];

  @override
  Widget build(BuildContext context) {
    final pages = [
      const DashboardPage(),
      const MaterialsPage(),
      const ExamPage(),
      const ProfilePage(),
    ];

    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFF087F5B),
        foregroundColor: Colors.white,
        title: Text(
          titles[selectedIndex],
          style: const TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: false,
      ),
      body: IndexedStack(
        index: selectedIndex,
        children: pages,
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: selectedIndex,
        onDestinationSelected: (index) {
          setState(() {
            selectedIndex = index;
          });
        },
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.home_outlined),
            selectedIcon: Icon(Icons.home),
            label: 'Beranda',
          ),
          NavigationDestination(
            icon: Icon(Icons.menu_book_outlined),
            selectedIcon: Icon(Icons.menu_book),
            label: 'Materi',
          ),
          NavigationDestination(
            icon: Icon(Icons.assignment_outlined),
            selectedIcon: Icon(Icons.assignment),
            label: 'Ujian',
          ),
          NavigationDestination(
            icon: Icon(Icons.person_outline),
            selectedIcon: Icon(Icons.person),
            label: 'Profil',
          ),
        ],
      ),
    );
  }
}

// ================= DASHBOARD =================

class DashboardPage extends StatelessWidget {
  const DashboardPage({super.key});

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<Map<String, dynamic>?>(
      future: AppDatabase.getUser(),
      builder: (context, snapshot) {
        final user = snapshot.data;

        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(
            child: CircularProgressIndicator(),
          );
        }

        final name = user?['name'] ?? 'Siswa';
        final xp = user?['xp'] ?? 0;
        final level = user?['level'] ?? 1;

        return ListView(
          padding: const EdgeInsets.all(18),
          children: [
            Container(
              padding: const EdgeInsets.all(22),
              decoration: BoxDecoration(
                color: const Color(0xFF087F5B),
                borderRadius: BorderRadius.circular(22),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Assalamu’alaikum 👋',
                    style: TextStyle(
                      color: Colors.white70,
                      fontSize: 15,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    name.toString(),
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 25,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 18),
                  Row(
                    children: [
                      _statItem('⭐ XP', '$xp'),
                      const SizedBox(width: 30),
                      _statItem('🏆 LEVEL', '$level'),
                    ],
                  ),
                ],
              ),
            ),

            const SizedBox(height: 24),

            const Text(
              'Menu Pembelajaran',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 15),

            GridView.count(
              crossAxisCount: 2,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              mainAxisSpacing: 12,
              crossAxisSpacing: 12,
              childAspectRatio: 1.25,
              children: [
                _menuCard(
                  context,
                  'Materi Tilawati',
                  Icons.menu_book,
                  const Color(0xFF087F5B),
                  1,
                ),
                _menuCard(
                  context,
                  'Latihan Soal',
                  Icons.quiz,
                  Colors.orange,
                  2,
                ),
                _menuCard(
                  context,
                  'Ujian UTS',
                  Icons.assignment,
                  Colors.blue,
                  2,
                ),
                _menuCard(
                  context,
                  'Ujian UAS',
                  Icons.school,
                  Colors.purple,
                  2,
                ),
              ],
            ),

            const SizedBox(height: 25),

            Container(
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(18),
              ),
              child: const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    '✨ Motivasi Hari Ini',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 17,
                    ),
                  ),
                  SizedBox(height: 10),
                  Text(
                    'Teruslah belajar dan berlatih membaca Al-Quran. '
                        'Setiap langkah kecil adalah kemajuan.',
                    style: TextStyle(
                      height: 1.5,
                      color: Colors.black54,
                    ),
                  ),
                ],
              ),
            ),
          ],
        );
      },
    );
  }

  Widget _statItem(String label, String value) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(color: Colors.white70),
        ),
        const SizedBox(height: 5),
        Text(
          value,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 23,
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    );
  }

  Widget _menuCard(
      BuildContext context,
      String title,
      IconData icon,
      Color color,
      int destination,
      ) {
    return InkWell(
      borderRadius: BorderRadius.circular(18),
      onTap: () {
        // Pindah menu melalui Bottom Navigation
        final state = context.findAncestorStateOfType<
            _MainScreenState>();

        state?.setState(() {
          state.selectedIndex = destination == 1 ? 1 :
          destination == 2 ? 2 : 2;
        });
      },
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(18),
          border: Border.all(
            color: color.withValues(alpha: 0.15),
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 32, color: color),
            const SizedBox(height: 12),
            Text(
              title,
              style: const TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 15,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ================= MATERI =================

class MaterialsPage extends StatelessWidget {
  const MaterialsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<List<Map<String, dynamic>>>(
      future: AppDatabase.getMaterials(),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(
            child: CircularProgressIndicator(),
          );
        }

        if (snapshot.hasError) {
          return const Center(
            child: Text('Gagal memuat materi.'),
          );
        }

        final materials = snapshot.data ?? [];

        return ListView.builder(
          padding: const EdgeInsets.all(16),
          itemCount: materials.length,
          itemBuilder: (context, index) {
            final item = materials[index];

            return Card(
              margin: const EdgeInsets.only(bottom: 12),
              color: Colors.white,
              child: ListTile(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => MaterialDetailPage(
                        title: item['title'].toString(),
                        description: item['description']?.toString() ?? '',
                        content: item['content']?.toString() ?? '',
                      ),
                    ),
                  );
                },
                contentPadding: const EdgeInsets.all(14),
                leading: CircleAvatar(
                  backgroundColor: const Color(0xFFE0F2E9),
                  child: Text(
                    '${index + 1}',
                    style: const TextStyle(
                      color: Color(0xFF087F5B),
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                title: Text(
                  item['title'],
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                  ),
                ),
                subtitle: Text(item['description'] ?? ''),
                trailing: const Icon(
                  Icons.arrow_forward_ios,
                  size: 16,
                ),
              ),
            );
          },
        );
      },
    );
  }
}

// ================= UJIAN =================


class ExamPage extends StatelessWidget {
  const ExamPage({super.key});

  void openQuiz(BuildContext context, String type) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => QuizScreen(examType: type),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(18),
      children: [
        const Text(
          'Pilih Jenis Ujian',
          style: TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 8),
        const Text(
          'Uji kemampuan dan kumpulkan XP!',
          style: TextStyle(color: Colors.grey),
        ),
        const SizedBox(height: 20),

        _examCard(
          context,
          'Latihan Soal',
          'Berlatih soal dan tingkatkan kemampuan.',
          Icons.quiz,
          Colors.orange,
          'Latihan',
        ),

        _examCard(
          context,
          'Ujian Tengah Semester',
          'Evaluasi pemahaman materi tengah semester.',
          Icons.assignment,
          Colors.blue,
          'UTS',
        ),

        _examCard(
          context,
          'Ujian Akhir Semester',
          'Evaluasi seluruh materi pembelajaran.',
          Icons.school,
          Colors.purple,
          'UAS',
        ),

        const SizedBox(height: 15),

        ElevatedButton.icon(
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => const HistoryPage(),
              ),
            );
          },
          icon: const Icon(Icons.history),
          label: const Text('Lihat Riwayat Nilai'),
        ),
      ],
    );
  }

  Widget _examCard(
      BuildContext context,
      String title,
      String description,
      IconData icon,
      Color color,
      String type,
      ) {
    return Card(
      color: Colors.white,
      margin: const EdgeInsets.only(bottom: 15),
      child: ListTile(
        contentPadding: const EdgeInsets.all(17),
        leading: Icon(icon, size: 35, color: color),
        title: Text(
          title,
          style: const TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),
        subtitle: Padding(
          padding: const EdgeInsets.only(top: 5),
          child: Text(description),
        ),
        trailing: const Icon(Icons.arrow_forward_ios, size: 16),
        onTap: () => openQuiz(context, type),
      ),
    );
  }
}

// ================= PROFIL =================


class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  Map<String, dynamic>? user;
  bool loading = true;

  @override
  void initState() {
    super.initState();
    loadProfile();
  }

  Future<void> loadProfile() async {
    final data = await AppDatabase.getUser();

    if (!mounted) return;

    setState(() {
      user = data;
      loading = false;
    });
  }


  Future<void> editName() async {
    final controller = TextEditingController(
      text: user?['name'] ?? '',
    );

    try {
      final newName = await showDialog<String>(
        context: context,
        builder: (dialogContext) {
          return AlertDialog(
            title: const Text('Ganti Nama'),
            content: TextField(
              controller: controller,
              autofocus: true,
              decoration: const InputDecoration(
                labelText: 'Nama siswa',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.person),
              ),
            ),
            actions: [
              TextButton(
                onPressed: () {
                  Navigator.pop(dialogContext);
                },
                child: const Text('Batal'),
              ),
              ElevatedButton(
                onPressed: () {
                  final value = controller.text.trim();

                  if (value.isNotEmpty) {
                    Navigator.pop(dialogContext, value);
                  }
                },
                child: const Text('Simpan'),
              ),
            ],
          );
        },
      );

      if (newName == null || newName.isEmpty) return;

      await AppDatabase.updateUserName(newName);
      await loadProfile();

      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Nama berhasil diperbarui!'),
        ),
      );
    } catch (e) {
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Gagal mengganti nama: $e'),
        ),
      );
    } finally {
      controller.dispose();
    }
  }


  // GANTI FOTO
  Future<void> editPhoto() async {
    final picker = ImagePicker();

    final XFile? image = await picker.pickImage(
      source: ImageSource.gallery,
      imageQuality: 80,
      maxWidth: 800,
    );

    if (image == null) return;

    final directory = await getApplicationDocumentsDirectory();

    final savedImage = await File(image.path).copy(
      '${directory.path}/profile_${DateTime.now().millisecondsSinceEpoch}.jpg',
    );

    await AppDatabase.updateUserPhoto(savedImage.path);

    await loadProfile();

    if (!mounted) return;

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Foto profil berhasil diperbarui!'),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    if (loading) {
      return const Center(
        child: CircularProgressIndicator(),
      );
    }

    final name = user?['name'] ?? 'Siswa';
    final className = user?['class_name'] ?? 'Belum ada kelas';
    final xp = user?['xp'] ?? 0;
    final level = user?['level'] ?? 1;
    final photoPath = user?['photo_path'];

    ImageProvider? profileImage;

    if (photoPath != null &&
        photoPath.toString().isNotEmpty &&
        File(photoPath.toString()).existsSync()) {
      profileImage = FileImage(File(photoPath.toString()));
    }

    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        const SizedBox(height: 20),

        // FOTO PROFIL
        Center(
          child: Stack(
            children: [
              CircleAvatar(
                radius: 58,
                backgroundColor: const Color(0xFFE0F2E9),
                backgroundImage: profileImage,
                child: profileImage == null
                    ? const Icon(
                  Icons.person,
                  size: 65,
                  color: Color(0xFF087F5B),
                )
                    : null,
              ),
              Positioned(
                bottom: 0,
                right: 0,
                child: InkWell(
                  onTap: editPhoto,
                  borderRadius: BorderRadius.circular(30),
                  child: Container(
                    padding: const EdgeInsets.all(9),
                    decoration: const BoxDecoration(
                      color: Color(0xFF087F5B),
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(
                      Icons.camera_alt,
                      color: Colors.white,
                      size: 20,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),

        const SizedBox(height: 15),

        // NAMA
        Center(
          child: Text(
            name.toString(),
            style: const TextStyle(
              fontSize: 23,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),

        const SizedBox(height: 5),

        Center(
          child: Text(
            className.toString(),
            style: const TextStyle(color: Colors.grey),
          ),
        ),

        const SizedBox(height: 18),

        Center(
          child: OutlinedButton.icon(
            onPressed: editName,
            icon: const Icon(Icons.edit),
            label: const Text('Ganti Nama'),
          ),
        ),

        const SizedBox(height: 25),

        // STATISTIK
        Card(
          color: Colors.white,
          child: Column(
            children: [
              ListTile(
                leading: const Icon(
                  Icons.star,
                  color: Colors.orange,
                ),
                title: const Text('Total XP'),
                trailing: Text(
                  '$xp',
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              const Divider(height: 1),
              ListTile(
                leading: const Icon(
                  Icons.emoji_events,
                  color: Colors.amber,
                ),
                title: const Text('Level'),
                trailing: Text(
                  '$level',
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),
        ),

        const SizedBox(height: 18),

        Card(
          color: Colors.white,
          child: const ListTile(
            leading: Icon(
              Icons.menu_book,
              color: Color(0xFF087F5B),
            ),
            title: Text('Tilawati Quest'),
            subtitle: Text('Belajar, Berlatih, dan Berprestasi'),
          ),
        ),
      ],
    );
  }
}


class MaterialDetailPage extends StatelessWidget {
  final String title;
  final String description;
  final String content;

  const MaterialDetailPage({
    super.key,
    required this.title,
    required this.description,
    required this.content,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Detail Materi'),
        backgroundColor: const Color(0xFF087F5B),
        foregroundColor: Colors.white,
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Container(
            padding: const EdgeInsets.all(25),
            decoration: BoxDecoration(
              color: const Color(0xFF087F5B),
              borderRadius: BorderRadius.circular(20),
            ),
            child: const Column(
              children: [
                Icon(
                  Icons.menu_book,
                  color: Colors.white,
                  size: 65,
                ),
                SizedBox(height: 12),
                Text(
                  'MATERI TILAWATI',
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 18,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 25),
          Text(
            title,
            style: const TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 12),
          Text(
            description,
            style: const TextStyle(
              color: Colors.grey,
              fontSize: 16,
            ),
          ),
          const SizedBox(height: 25),
          const Text(
            'Penjelasan Materi',
            style: TextStyle(
              fontSize: 19,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 12),
          Container(
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
            ),
            child: Text(
              content,
              style: const TextStyle(
                fontSize: 17,
                height: 1.8,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class HistoryPage extends StatelessWidget {
  const HistoryPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Riwayat Nilai'),
        backgroundColor: const Color(0xFF087F5B),
        foregroundColor: Colors.white,
      ),
      body: FutureBuilder<List<Map<String, dynamic>>>(
        future: AppDatabase.getResults(),
        builder: (context, snapshot) {
          if (snapshot.connectionState ==
              ConnectionState.waiting) {
            return const Center(
              child: CircularProgressIndicator(),
            );
          }

          if (snapshot.hasError) {
            return const Center(
              child: Text('Gagal memuat riwayat.'),
            );
          }

          final results = snapshot.data ?? [];

          if (results.isEmpty) {
            return const Center(
              child: Text(
                'Belum ada riwayat ujian.',
                style: TextStyle(fontSize: 16),
              ),
            );
          }

          return ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: results.length,
            itemBuilder: (context, index) {
              final result = results[index];

              final date = DateTime.tryParse(
                result['created_at']?.toString() ?? '',
              );

              final dateText = date == null
                  ? '-'
                  : '${date.day}/${date.month}/${date.year}';

              return Card(
                color: Colors.white,
                margin: const EdgeInsets.only(bottom: 12),
                child: ListTile(
                  leading: const CircleAvatar(
                    backgroundColor: Color(0xFFE0F2E9),
                    child: Icon(
                      Icons.emoji_events,
                      color: Color(0xFF087F5B),
                    ),
                  ),
                  title: Text(
                    result['exam_type'].toString(),
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  subtitle: Text(
                    'Tanggal: $dateText\n'
                        'Benar: ${result['total_questions']} soal',
                  ),
                  isThreeLine: true,
                  trailing: Text(
                    '${result['score']}',
                    style: const TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF087F5B),
                    ),
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
