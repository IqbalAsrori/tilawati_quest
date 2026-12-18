import 'package:flutter/material.dart';
import '../pdf_view_page.dart';

class MateriDetailScreen extends StatelessWidget {
  final String title;
  final String pdfPath;

  const MateriDetailScreen({
    super.key,
    required this.title,
    required this.pdfPath,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(title)),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.menu_book_rounded, size: 100, color: Colors.green[700]),
            const SizedBox(height: 20),
            Text(
              "Baca Materi $title",
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 30),
            ElevatedButton.icon(
              icon: const Icon(Icons.picture_as_pdf),
              label: const Text("Buka PDF"),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => PDFViewPage(pdfPath: pdfPath),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
