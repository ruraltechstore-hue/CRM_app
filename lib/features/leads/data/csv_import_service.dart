import 'dart:convert';
import 'package:file_picker/file_picker.dart';
import 'package:csv/csv.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';


class CsvImportData {
  final List<String> headers;
  final List<List<dynamic>> rows;

  CsvImportData({required this.headers, required this.rows});
}

final csvImportServiceProvider = Provider<CsvImportService>((ref) {
  return CsvImportService();
});

class CsvImportService {
  Future<CsvImportData?> pickAndParseCsv() async {
    final result = await FilePicker.platform.pickFiles(
      type: FileType.custom,
      allowedExtensions: ['csv'],
      withData: true,
    );

    if (result == null || result.files.isEmpty) {
      return null;
    }

    final file = result.files.first;
    if (file.bytes == null) {
      throw Exception('Could not read file bytes');
    }

    final csvString = utf8.decode(file.bytes!);
    final List<List<dynamic>> rows = const CsvToListConverter().convert(csvString);

    if (rows.isEmpty || rows.length == 1) {
      throw Exception('CSV file is empty or only contains headers');
    }

    final headers = rows.first.map((e) => e.toString().trim()).toList();
    final dataRows = rows.sublist(1);

    return CsvImportData(headers: headers, rows: dataRows);
  }
}
