import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

class ProductProvider with ChangeNotifier {
  List<Product> _products = [];
  bool _isLoading = false;

  List<Product> get products => _products;
  bool get isLoading => _isLoading;

  // Fetch products from backend
  Future<void> fetchProducts() async {
    _isLoading = true;
    notifyListeners();

    final response = await http.get(
      Uri.parse('http://your-laravel-api-url/api/products'),
      headers: {
        'Authorization': 'tQddbobTFzlyiBHUyq48FjcFa3DtlNhP1GfSXeTf5eb69c27', // Add the JWT token here
      },
    );

    if (response.statusCode == 200) {
      final List<dynamic> data = json.decode(response.body);
      _products = data.map((item) => Product.fromJson(item)).toList();
    } else {
      // Handle error
      throw Exception('Failed to load products');
    }

    _isLoading = false;
    notifyListeners();
  }

  // Add a new product
  Future<void> addProduct(Product product) async {
    _isLoading = true;
    notifyListeners();

    final response = await http.post(
      Uri.parse('http://your-laravel-api-url/api/products'),
      headers: {
        'Authorization': 'tQddbobTFzlyiBHUyq48FjcFa3DtlNhP1GfSXeTf5eb69c27',
        'Content-Type': 'application/json',
      },
      body: json.encode(product.toJson()),
    );

    if (response.statusCode == 201) {
      _products.add(Product.fromJson(json.decode(response.body)));
    } else {
      throw Exception('Failed to add product');
    }

    _isLoading = false;
    notifyListeners();
  }

  // Update a product
  Future<void> updateProduct(Product product) async {
    final response = await http.put(
      Uri.parse('http://your-laravel-api-url/api/products/${product.id}'),
      headers: {
        'Authorization': 'tQddbobTFzlyiBHUyq48FjcFa3DtlNhP1GfSXeTf5eb69c27',
        'Content-Type': 'application/json',
      },
      body: json.encode(product.toJson()),
    );

    if (response.statusCode == 200) {
      final updatedProduct = Product.fromJson(json.decode(response.body));
      final index = _products.indexWhere((prod) => prod.id == product.id);
      if (index != -1) {
        _products[index] = updatedProduct;
      }
    } else {
      throw Exception('Failed to update product');
    }
    notifyListeners();
  }

  // Delete a product
  Future<void> deleteProduct(int productId) async {
    final response = await http.delete(
      Uri.parse('http://your-laravel-api-url/api/products/$productId'),
      headers: {
        'Authorization': 'tQddbobTFzlyiBHUyq48FjcFa3DtlNhP1GfSXeTf5eb69c27',
      },
    );

    if (response.statusCode == 200) {
      _products.removeWhere((prod) => prod.id == productId);
    } else {
      throw Exception('Failed to delete product');
    }
    notifyListeners();
  }
}

class Product {
  final int id;
  final String name;
  final String description;
  final double price;
  final String imageUrl;

  Product({
    required this.id,
    required this.name,
    required this.description,
    required this.price,
    required this.imageUrl,
  });

  factory Product.fromJson(Map<String, dynamic> json) {
    return Product(
      id: json['id'],
      name: json['name'],
      description: json['description'],
      price: json['price'].toDouble(),
      imageUrl: json['image_url'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'description': description,
      'price': price,
      'image_url': imageUrl,
    };
  }
}
