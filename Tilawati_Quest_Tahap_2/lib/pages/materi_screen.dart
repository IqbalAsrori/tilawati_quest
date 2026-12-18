import 'package:flutter/material.dart';
import '../pdf_view_page.dart'; // pastikan file ini ada di lib/pdf_view_page.dart

class MateriScreen extends StatelessWidget {
  const MateriScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, String>> materiList = [
      {"title": "Pra Tilawati", "file": "assets/materi/pra.pdf"},
      {"title": "Jilid 1", "file": "assets/materi/jilid1.pdf"},
      {"title": "Jilid 2", "file": "assets/materi/jilid2.pdf"},
      {"title": "Jilid 3", "file": "assets/materi/jilid3.pdf"},
      {"title": "Jilid 4", "file": "assets/materi/jilid4.pdf"},
      {"title": "Jilid 5", "file": "assets/materi/jilid5.pdf"},
      {"title": "Jilid 6", "file": "assets/materi/jilid6.pdf"},
      {"title": "Al-Qur'an", "file": "assets/materi/alquran.pdf"},
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text("Materi Tilawati"),
        centerTitle: true,
        backgroundColor: Colors.teal,
      ),
      body: ListView.builder(
        itemCount: materiList.length,
        itemBuilder: (context, index) {
          final materi = materiList[index];
          return Card(
            margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            child: ListTile(
              title: Text(materi['title']!),
              trailing: const Icon(Icons.picture_as_pdf, color: Colors.red),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => PDFViewPage(pdfPath: materi['file']!),
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}
