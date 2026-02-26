import 'package:csv/csv.dart';
import 'package:flutter/services.dart';

class CsvLoader {
  static Future<List<List<dynamic>>> loadCsv(String path) async {
    try {
      final data = await rootBundle.loadString(path);
      // Normalize line endings: GitHub Actions checks out files with \n,
      // but CsvToListConverter defaults to \r\n — normalize to \n first.
      final normalized = data.replaceAll('\r\n', '\n');
      return const CsvToListConverter(eol: '\n').convert(normalized);
    } catch (e) {
      print('Error loading CSV: $e');
      return [];
    }
  }

  static Future<List<List<dynamic>>> loadSimulationCsv(String filename) async {
    final path = 'assets/data/$filename';
    return loadCsv(path);
  }
}