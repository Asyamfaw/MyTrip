import 'package:flutter/material.dart';

/// Represents a tourism category loaded from `assets/data/categories.json`.
class Category {
  const Category({
    required this.id,
    required this.name,
    required this.icon,
  });

  final String id;
  final String name;
  final String icon;

  factory Category.fromJson(Map<String, dynamic> json) {
    return Category(
      id: (json['id'] ?? '').toString(),
      name: (json['name'] ?? '').toString(),
      icon: (json['icon'] ?? '').toString(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'icon': icon,
    };
  }

  IconData get iconData {
    switch (icon) {
      case 'landscape':
        return Icons.forest_outlined;
      case 'beach':
        return Icons.beach_access_outlined;
      case 'mountain':
        return Icons.terrain_outlined;
      case 'history':
        return Icons.temple_buddhist_outlined;
      case 'culture':
        return Icons.theater_comedy_outlined;
      case 'entertainment':
        return Icons.attractions_outlined;
      default:
        return Icons.explore_outlined;
    }
  }
}
