import 'dart:io';
import 'package:csv/csv.dart';

import 'dart:convert';
void main() async {
  try {
    final file = File('assets/data/shoes.csv');
    final bytes = await file.readAsBytes();
    final csvString = utf8.decode(bytes, allowMalformed: true);
    final rows = const CsvDecoder().convert(csvString);
    print('Total rows: ${rows.length}');
    if (rows.length > 1) {
      print('First row columns size: ${rows[1].length}');
      for (var i = 0; i < rows[1].length; i++) {
        print('col $i: ${rows[1][i]}');
      }
    }
  } catch (e, stack) {
    print('Error: $e');
    print(stack);
  }
}
