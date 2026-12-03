/// Represents an Indonesian tourist destination loaded from local JSON.
class Destination {
  const Destination({
    required this.id,
    required this.name,
    required this.location,
    required this.category,
    required this.rating,
    required this.reviewCount,
    required this.price,
    required this.imageUrl,
    required this.description,
    required this.openingHours,
    required this.highlights,
  });

  final String id;
  final String name;
  final String location;
  final String category;
  final double rating;
  final int reviewCount;
  final int price;
  final String imageUrl;
  final String description;
  final String openingHours;
  final List<String> highlights;

  factory Destination.fromJson(Map<String, dynamic> json) {
    final rawHighlights = json['highlights'];
    final highlights = rawHighlights is List
        ? rawHighlights.map((e) => e.toString()).toList()
        : const <String>[];

    return Destination(
      id: (json['id'] ?? '').toString(),
      name: (json['name'] ?? '').toString(),
      location: (json['location'] ?? '').toString(),
      category: (json['category'] ?? '').toString(),
      rating: (json['rating'] is num) ? (json['rating'] as num).toDouble() : 0.0,
      reviewCount: (json['reviewCount'] is num) ? (json['reviewCount'] as num).toInt() : 0,
      price: (json['price'] is num) ? (json['price'] as num).toInt() : 0,
      imageUrl: (json['imageUrl'] ?? '').toString(),
      description: (json['description'] ?? '').toString(),
      openingHours: (json['openingHours'] ?? '').toString(),
      highlights: highlights,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'location': location,
      'category': category,
      'rating': rating,
      'reviewCount': reviewCount,
      'price': price,
      'imageUrl': imageUrl,
      'description': description,
      'openingHours': openingHours,
      'highlights': highlights,
    };
  }
}
