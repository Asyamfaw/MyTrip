import 'dart:convert';

import 'package:flutter/services.dart';

import '../models/category.dart';
import '../models/destination.dart';

/// Repository responsible for loading destination and category data from local JSON assets.
class DestinationRepository {
  const DestinationRepository([this._bundle]);

  static const String _destinationsPath = 'assets/data/destinations.json';
  static const String _categoriesPath = 'assets/data/categories.json';

  final AssetBundle? _bundle;

  AssetBundle get _assetBundle => _bundle ?? rootBundle;

  Future<List<Destination>> loadDestinations() async {
    final jsonString = await _assetBundle.loadString(_destinationsPath);
    final decoded = json.decode(jsonString);
    if (decoded is! List) {
      throw const FormatException('Invalid destinations JSON format: expected List.');
    }
    return decoded
        .whereType<Map<String, dynamic>>()
        .map(Destination.fromJson)
        .toList();
  }

  Future<List<Category>> loadCategories() async {
    final jsonString = await _assetBundle.loadString(_categoriesPath);
    final decoded = json.decode(jsonString);
    if (decoded is! List) {
      throw const FormatException('Invalid categories JSON format: expected List.');
    }
    return decoded
        .whereType<Map<String, dynamic>>()
        .map(Category.fromJson)
        .toList();
  }
}
