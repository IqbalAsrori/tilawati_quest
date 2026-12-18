import 'package:flutter/material.dart';
import 'package:syncfusion_flutter_pdfviewer/pdfviewer.dart';

class PDFViewPage extends StatelessWidget {
  final String pdfPath;

  const PDFViewPage({super.key, required this.pdfPath});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Lihat Materi"),
        backgroundColor: Colors.teal,
      ),
      body: SfPdfViewer.asset(pdfPath),
    );
  }
}
