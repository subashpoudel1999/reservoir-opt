import 'package:csv/csv.dart';
import 'package:flutter/services.dart';

class CsvLoader {
  static Future<List<List<dynamic>>> loadCsv(String path) async {
    try {
      final data = await rootBundle.loadString(path);
      return const CsvToListConverter().convert(data);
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