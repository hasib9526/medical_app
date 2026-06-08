import 'dart:convert';
import 'package:flutter/services.dart';

class Medicine {
  final String brand;
  final String generic;
  final String strength;
  final String form;
  final String company;
  final String category;

  const Medicine({
    required this.brand,
    required this.generic,
    required this.strength,
    required this.form,
    required this.company,
    required this.category,
  });

  factory Medicine.fromJson(Map<String, dynamic> j) => Medicine(
        brand: j['brand'] ?? '',
        generic: j['generic'] ?? '',
        strength: j['strength'] ?? '',
        form: j['form'] ?? '',
        company: j['company'] ?? '',
        category: j['category'] ?? '',
      );
}

class MedicineSearchService {
  static List<Medicine>? _cache;

  static Future<List<Medicine>> _load() async {
    if (_cache != null) return _cache!;
    final json = await rootBundle.loadString('assets/data/bd_medicines.json');
    final list = jsonDecode(json) as List;
    _cache = list.map((e) => Medicine.fromJson(e as Map<String, dynamic>)).toList();
    return _cache!;
  }

  static Future<List<Medicine>> search(String query) async {
    final q = query.trim().toLowerCase();
    if (q.length < 2) return [];

    final all = await _load();
    final words = q.split(' ').where((w) => w.isNotEmpty).toList();

    return all.where((m) {
      final haystack =
          '${m.brand} ${m.generic} ${m.category} ${m.company}'.toLowerCase();
      return words.every((w) => haystack.contains(w));
    }).toList();
  }
}
