class Product {
  final String id;
  final String name;
  final String description;
  final double price;
  final double? originalPrice;
  final String category;
  final String unit;
  final int stock;
  final double rating;
  final int reviewCount;
  final String imageUrl;
  final bool isOnSale;

  Product({
    required this.id,
    required this.name,
    required this.description,
    required this.price,
    this.originalPrice,
    required this.category,
    required this.unit,
    required this.stock,
    required this.rating,
    required this.reviewCount,
    required this.imageUrl,
    required this.isOnSale,
  });

  Map<String, dynamic> toJson() => {
    'id': id,
    'name': name,
    'description': description,
    'price': price,
    'originalPrice': originalPrice,
    'category': category,
    'unit': unit,
    'stock': stock,
    'rating': rating,
    'reviewCount': reviewCount,
    'imageUrl': imageUrl,
    'isOnSale': isOnSale,
  };

  factory Product.fromJson(Map<String, dynamic> json) => Product(
    id: json['id'],
    name: json['name'],
    description: json['description'],
    price: json['price'].toDouble(),
    originalPrice: json['originalPrice']?.toDouble(),
    category: json['category'],
    unit: json['unit'],
    stock: json['stock'],
    rating: json['rating'].toDouble(),
    reviewCount: json['reviewCount'],
    imageUrl: json['imageUrl'],
    isOnSale: json['isOnSale'],
  );

  double get discountPercentage {
    if (originalPrice == null || originalPrice! <= price) return 0;
    return ((originalPrice! - price) / originalPrice!) * 100;
  }

  bool get isInStock => stock > 0;
  bool get isLowStock => stock <= 5;
}