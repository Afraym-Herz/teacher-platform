import 'dart:typed_data';

import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;

import '../errors/failure.dart';
import '../result/result.dart';

/// Interface for Arabic-capable code-sheet PDF generation.
abstract interface class PdfExportService {
  FutureResult<Uint8List> buildCodeSheetPdf({
    required String batchId,
    required String lessonTitle,
    required List<String> codes,
  });
}

/// Lightweight PDF generator for one-time code sheets.
///
/// Uses the built-in Helvetica font for Latin/digit code sheets. Surfacing a
/// custom Arabic font asset can be added later without changing callers.
class SimplePdfExportService implements PdfExportService {
  const SimplePdfExportService();

  @override
  FutureResult<Uint8List> buildCodeSheetPdf({
    required String batchId,
    required String lessonTitle,
    required List<String> codes,
  }) async {
    try {
      final doc = pw.Document();
      doc.addPage(
        pw.MultiPage(
          pageFormat: PdfPageFormat.a4,
          build: (_) => [
            pw.Header(level: 0, text: 'Unlock codes'),
            pw.Text('Batch: $batchId'),
            pw.Text('Lesson: $lessonTitle'),
            pw.SizedBox(height: 16),
            pw.Wrap(
              spacing: 12,
              runSpacing: 8,
              children: [
                for (final code in codes)
                  pw.Container(
                    padding: const pw.EdgeInsets.all(6),
                    decoration: pw.BoxDecoration(
                      border: pw.Border.all(color: PdfColors.grey600, width: 0.5),
                    ),
                    child: pw.Text(
                      code,
                      style: const pw.TextStyle(fontSize: 12),
                    ),
                  ),
              ],
            ),
          ],
        ),
      );
      return Right(await doc.save());
    } catch (_) {
      return Left(Failure.internal());
    }
  }
}
