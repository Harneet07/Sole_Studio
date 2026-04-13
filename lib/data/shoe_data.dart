import 'dart:convert';
import 'dart:typed_data';
import 'package:flutter/services.dart' show rootBundle;
import 'package:csv/csv.dart';
import '../models/shoe_model.dart';

class ShoeData {
  static List<Shoe> _shoes = [];
  
  static Future<void> init() async {
    final byteData = await rootBundle.load('assets/data/shoes.csv');
    final Uint8List bytes = byteData.buffer.asUint8List();
    final csvString = utf8.decode(bytes, allowMalformed: true);
    final List<List<dynamic>> rows = const CsvDecoder().convert(csvString);
    
    // Skip header row
    _shoes = rows.skip(1).map((row) => Shoe.fromCsv(row)).toList();
  }

  static List<Shoe> getAllShoes() {
    return _shoes;
  }

  static List<String> getCategories() {
    return ['All', 'Running', 'Lifestyle', 'Skate', 'Training'];
  }

  static List<Shoe> getFeatured() {
    return _shoes.where((s) => s.isFeatured).toList();
  }

  static List<Shoe> getByCategory(String category) {
    if (category == 'All') return _shoes;
    return _shoes.where((s) => s.category == category).toList();
  }
}
