import 'dart:io';
import 'package:flutter/material.dart';
import 'package:syncfusion_flutter_pdfviewer/pdfviewer.dart';
import '../../../../core/database/app_database.dart';

class PdfPreviewScreen extends StatelessWidget {
  final ClientDocument document;

  const PdfPreviewScreen({super.key, required this.document});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(document.displayName),
      ),
      body: SfPdfViewer.file(
        File(document.filePath),
      ),
    );
  }
}
