class Destination {
  final String id;
  final String name;
  final String category;
  final String location;
  final String description;
  final double rating;
  final int reviewCount;
  final double estimatedBudget;
  final String imageUrl;
  final List<String> gallery;
  final bool isTrending;
  final bool isPopular;

  Destination({
    required this.id,
    required this.name,
    required this.category,
    required this.location,
    required this.description,
    required this.rating,
    required this.reviewCount,
    required this.estimatedBudget,
    required this.imageUrl,
    this.gallery = const [],
    this.isTrending = false,
    this.isPopular = false,
  });

  factory Destination.fromJson(Map<String, dynamic> json) {
    return Destination(
      id: json['id']?.toString() ?? '',
      name: json['name'] ?? '',
      category: json['category'] ?? '',
      location: json['location'] ?? '',
      description: json['description'] ?? '',
      rating: (json['rating'] ?? 0.0).toDouble(),
      reviewCount: json['review_count'] ?? json['reviewCount'] ?? 0,
      estimatedBudget: (json['estimated_budget'] ?? json['estimatedBudget'] ?? 0.0).toDouble(),
      imageUrl: json['image_url'] ?? json['imageUrl'] ?? '',
      gallery: List<String>.from(json['gallery'] ?? []),
      isTrending: json['is_trending'] ?? json['isTrending'] ?? false,
      isPopular: json['is_popular'] ?? json['isPopular'] ?? false,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'category': category,
      'location': location,
      'description': description,
      'rating': rating,
      'reviewCount': reviewCount,
      'estimatedBudget': estimatedBudget,
      'imageUrl': imageUrl,
      'gallery': gallery,
      'isTrending': isTrending,
      'isPopular': isPopular,
    };
  }
}
