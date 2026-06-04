/// Product model for home screen.
/// Contains dummy data for demonstration purposes.
library;

import '../../../../core/util/app_import.dart';

class ProductModel extends Equatable {
  final String id;
  final String title;
  final String description;
  final double price;
  final double rating;
  final int stock;
  final String category;
  final int discountPercent;
  final String imageUrl;

  const ProductModel({
    required this.id,
    required this.title,
    required this.description,
    required this.price,
    required this.rating,
    required this.stock,
    required this.category,
    required this.discountPercent,
    required this.imageUrl,
  });

  @override
  List<Object?> get props => [
        id,
        title,
        description,
        price,
        rating,
        stock,
        category,
        discountPercent,
        imageUrl,
      ];

  /// Create a copy with some fields changed
  ProductModel copyWith({
    String? id,
    String? title,
    String? description,
    double? price,
    double? rating,
    int? stock,
    String? category,
    int? discountPercent,
    String? imageUrl,
  }) {
    return ProductModel(
      id: id ?? this.id,
      title: title ?? this.title,
      description: description ?? this.description,
      price: price ?? this.price,
      rating: rating ?? this.rating,
      stock: stock ?? this.stock,
      category: category ?? this.category,
      discountPercent: discountPercent ?? this.discountPercent,
      imageUrl: imageUrl ?? this.imageUrl,
    );
  }

  /// Dummy product data for home screen
  static List<ProductModel> getDummyProducts() {
    return [
      ProductModel(
        id: '1',
        title: 'Fresh Garden Salad',
        description:
            'A refreshing mix of crisp greens, cherry tomatoes, and shaved parmesan tossed in a…',
        price: 9.99,
        rating: 4.94,
        stock: 5,
        category: 'beauty',
        discountPercent: 7,
        imageUrl: 'https://www.figma.com/api/mcp/asset/d90730ce-53a2-452c-a110-dbda9c54ca58',
      ),
      ProductModel(
        id: '2',
        title: 'Creamy Fettuccine',
        description:
            'Indulge in our signature handmade pasta swirled in a rich, velvety garlic cream sauce…',
        price: 24.50,
        rating: 4.80,
        stock: 12,
        category: 'beauty',
        discountPercent: 0,
        imageUrl: 'https://www.figma.com/api/mcp/asset/5652c3d3-38e0-47d5-b303-0ec159fa40b7',
      ),
    ];
  }

  /// Convert to JSON (for future API integration)
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'price': price,
      'rating': rating,
      'stock': stock,
      'category': category,
      'discountPercent': discountPercent,
      'imageUrl': imageUrl,
    };
  }

  /// Create from JSON (for future API integration)
  factory ProductModel.fromJson(Map<String, dynamic> json) {
    return ProductModel(
      id: json['id'] as String,
      title: json['title'] as String,
      description: json['description'] as String,
      price: (json['price'] as num).toDouble(),
      rating: (json['rating'] as num).toDouble(),
      stock: json['stock'] as int,
      category: json['category'] as String,
      discountPercent: json['discountPercent'] as int,
      imageUrl: json['imageUrl'] as String,
    );
  }
}
