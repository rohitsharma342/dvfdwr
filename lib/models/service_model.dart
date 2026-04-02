class ServiceModel {
  final String id;
  final String title;
  final String description;
  final String category;
  final double price;
  final double rating;
  final int reviewCount;
  final String providerName;
  final String providerImage;
  final List<String> images;
  final int duration;
  final bool isTrending;

  ServiceModel({
    required this.id,
    required this.title,
    required this.description,
    required this.category,
    required this.price,
    required this.rating,
    required this.reviewCount,
    required this.providerName,
    required this.providerImage,
    required this.images,
    required this.duration,
    this.isTrending = false,
  });

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'category': category,
      'price': price,
      'rating': rating,
      'reviewCount': reviewCount,
      'providerName': providerName,
      'providerImage': providerImage,
      'images': images,
      'duration': duration,
      'isTrending': isTrending,
    };
  }

  factory ServiceModel.fromJson(Map<String, dynamic> json) {
    return ServiceModel(
      id: json['id'] ?? '',
      title: json['title'] ?? '',
      description: json['description'] ?? '',
      category: json['category'] ?? '',
      price: (json['price'] ?? 0).toDouble(),
      rating: (json['rating'] ?? 0).toDouble(),
      reviewCount: json['reviewCount'] ?? 0,
      providerName: json['providerName'] ?? '',
      providerImage: json['providerImage'] ?? '',
      images: List<String>.from(json['images'] ?? []),
      duration: json['duration'] ?? 60,
      isTrending: json['isTrending'] ?? false,
    );
  }
}