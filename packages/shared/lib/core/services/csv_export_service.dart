import 'package:csv/csv.dart';

/// Builds UTF-8 with BOM CSV payloads so Excel opens Arabic text correctly.
class CsvExportService {
  const CsvExportService();

  static const String utf8Bom = '\uFEFF';

  /// Converts [headers] and [rows] into a UTF-8 BOM CSV string.
  String encode({
    required List<String> headers,
    required List<List<dynamic>> rows,
  }) {
    final converter = const ListToCsvConverter();
    final data = [headers, ...rows];
    return '$utf8Bom${converter.convert(data)}';
  }

  /// Parses CSV text (stripping UTF-8 BOM if present) into rows.
  List<List<dynamic>> parse(String raw) {
    final cleaned = raw.startsWith(utf8Bom) ? raw.substring(1) : raw;
    return const CsvToListConverter(eol: '\n').convert(
      cleaned.replaceAll('\r\n', '\n'),
    );
  }
}

