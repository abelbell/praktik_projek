class Product {
  final int id;
  final int userId;
  final String name;
  final String description;
  final String brand;
  final double price;
  final String category;
  final String? imageUrl;
  final int stock;
  final bool isFeatured;
  final DateTime createdAt;
  final double rating;
  final bool isPowered;

  // Constructor with required and optional parameters
  Product({
    required this.id,
    required this.userId,
    required this.name,
    required this.description,
    required this.brand,
    required this.price,
    required this.category,
    this.imageUrl,
    required this.stock,
    required this.isFeatured,
    required this.createdAt,
    required this.rating,
    required this.isPowered,
  });

  // Factory constructor to create a Product from JSON data
  factory Product.fromJson(Map<String, dynamic> json) {
    return Product(
      id: json['id'],
      userId: json['user_id'],
      name: json['name'],
      description: json['description'],
      brand: json['brand'],
      price: double.parse(json['price'].toString()),
      category: json['category'],
      imageUrl: json['image_url'],
      stock: json['stock'],
      isFeatured: json['is_featured'] == 1 || json['is_featured'] == true,
      createdAt: DateTime.parse(json['created_at']),
      rating: json['rating'] != null ? json['rating'].toDouble() : 0.0, // Handling potential null value for rating
      isPowered: json['is_powered'] == true || json['is_powered'] == 1, // Assuming 1 or true indicates a powered product
    );
  }

  // Method to convert the Product object into a JSON map for API calls or storage
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'user_id': userId,
      'name': name,
      'description': description,
      'brand': brand,
      'price': price,
      'category': category,
      'image_url': imageUrl,
      'stock': stock,
      'is_featured': isFeatured,
      'rating': rating,
      'is_powered': isPowered,
      'created_at': createdAt.toIso8601String(),
    };
  }
}
