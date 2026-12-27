import 'dart:typed_data';

import '../result/result.dart';

/// Interface for Arabic-capable code-sheet PDF generation.
/// Wire concrete font-embedding implementation when export UI is built.
abstract interface class PdfExportService {
  FutureResult<Uint8List> buildCodeSheetPdf({
    required String batchId,
    required String lessonTitle,
    required List<String> codes,
  });
}

