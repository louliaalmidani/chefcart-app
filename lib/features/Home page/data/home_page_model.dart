// import 'package:flutter/material.dart';
//
// // --- COLORS ---
// const kPrimaryYellow = Color(0xFFffff99);
// const kSecondaryBlue = Color(0xff1d2763);
// const kWhite = Colors.white;
//
// // --- DATA MODELS ---
//
// class Category {
//   final String id;
//   final String name;
//   final String iconEmoji;
//
//   Category({
//     required this.id,
//     required this.name,
//     required this.iconEmoji,
//   });
//
//   factory Category.fromMap(Map<String, dynamic> data) {
//     return Category(
//       id: data['id'] ?? '',
//       name: data['name'] ?? '',
//       iconEmoji: data['iconEmoji'] ?? '',
//     );
//   }
// }
//
// class Product {
//   final String id;
//   final String name;
//   final String description;
//   final double price;
//   final String unit;
//   final String imageUrl;
//   final double rating;
//   final bool isDiscount;
//
//   Product({
//     required this.id,
//     required this.name,
//     required this.description,
//     required this.price,
//     required this.unit,
//     required this.imageUrl,
//     this.rating = 4.5,
//     this.isDiscount = false,
//   });
//
//   factory Product.fromMap(Map<String, dynamic> data) {
//     return Product(
//       id: data['id'] ?? '',
//       name: data['name'] ?? 'Unknown',
//       description: data['description'] ?? '',
//       price: (data['price'] is int)
//           ? (data['price'] as int).toDouble()
//           : (data['price'] ?? 0.0),
//       unit: data['unit'] ?? 'pc',
//       imageUrl: data['imageUrl'] ?? '',
//       rating: (data['rating'] is int)
//           ? (data['rating'] as int).toDouble()
//           : (data['rating'] ?? 4.5),
//       isDiscount: data['isDiscount'] ?? false,
//     );
//   }
// }
//
// class CartItem {
//   final Product product;
//   int quantity;
//
//   CartItem({required this.product, this.quantity = 1});
// }
//
// // --- NEW: ORDER MODEL ---
// class OrderModel {
//   final String id;
//   final DateTime date;
//   final String status;
//   final double totalAmount;
//   final int itemsCount;
//
//   OrderModel({
//     required this.id,
//     required this.date,
//     required this.status,
//     required this.totalAmount,
//     required this.itemsCount,
//   });
// }
//
// // --- MOCK DATA ---
//
// final List<Category> mockCategories = [
//   Category(id: '1', name: 'Fruits', iconEmoji: '🍎'),
//   Category(id: '2', name: 'Veggies', iconEmoji: '🥦'),
//   Category(id: '3', name: 'Dairy', iconEmoji: '🧀'),
//   Category(id: '4', name: 'Bread', iconEmoji: '🍞'),
//   Category(id: '5', name: 'Meat', iconEmoji: '🥩'),
//   Category(id: '6', name: 'Drinks', iconEmoji: '🥤'),
// ];
//
// // UPDATED WITH WORKING URLS
// final List<Product> mockProducts = [
//   Product(
//     id: '101',
//     name: 'Bananas',
//     description: 'Fresh tropical bananas from Ecuador.',
//     price: 1.99,
//     unit: 'kg',
//     imageUrl: 'https://images.unsplash.com/photo-1603833665858-e61d17a86224?ixlib=rb-1.2.1&auto=format&fit=crop&w=500&q=60',
//     rating: 4.8,
//   ),
//   Product(
//     id: '102',
//     name: 'Red Apple',
//     description: 'Sweet and crunchy red apples.',
//     price: 2.50,
//     unit: 'kg',
//     imageUrl: 'https://images.unsplash.com/photo-1560806887-1e4cd0b6cbd6?ixlib=rb-1.2.1&auto=format&fit=crop&w=500&q=60',
//     rating: 4.5,
//     isDiscount: true,
//   ),
//   Product(
//     id: '103',
//     name: 'Freshh Milk',
//     description: 'Full cream milk, 100% natural.',
//     price: 1.20,
//     unit: 'L',
//     imageUrl: 'https://images.unsplash.com/photo-1563636619-e9143da7973b?ixlib=rb-1.2.1&auto=format&fit=crop&w=500&q=60',
//     rating: 4.9,
//   ),
//   Product(
//     id: '104',
//     name: 'Cheddar Cheese',
//     description: 'Aged cheddar cheese block.',
//     price: 5.50,
//     unit: 'pc',
//     imageUrl: 'https://images.unsplash.com/photo-1618160702438-9b02ab6515c9?ixlib=rb-1.2.1&auto=format&fit=crop&w=500&q=60',
//     rating: 4.7,
//   ),
//   Product(
//     id: '105',
//     name: 'Sourdough Bread',
//     description: 'Freshly baked sourdough bread.',
//     price: 3.99,
//     unit: 'pc',
//     imageUrl: 'https://images.unsplash.com/photo-1509440159596-0249088772ff?ixlib=rb-1.2.1&auto=format&fit=crop&w=500&q=60',
//   ),
//   Product(
//     id: '106',
//     name: 'Avocado',
//     description: 'Ripe and ready to eat avocados.',
//     price: 1.50,
//     unit: 'pc',
//     imageUrl: 'https://images.unsplash.com/photo-1519162808019-7de1683fa2ad?ixlib=rb-1.2.1&auto=format&fit=crop&w=500&q=60',
//     rating: 4.9,
//     isDiscount: true,
//   ),
//
// ];
//
// // --- MOCK ORDERS ---
// final List<OrderModel> mockOrders = [
//   OrderModel(
//     id: "#ORD-9921",
//     date: DateTime.now().subtract(const Duration(days: 2)),
//     status: "Delivered",
//     totalAmount: 45.50,
//     itemsCount: 5,
//   ),
//   OrderModel(
//     id: "#ORD-9988",
//     date: DateTime.now(),
//     status: "Processing",
//     totalAmount: 12.99,
//     itemsCount: 2,
//   ),
// ];

import 'package:flutter/material.dart';

// --- COLORS ---
const kPrimaryYellow = Color(0xFFffff99);
const kSecondaryBlue = Color(0xff1d2763);
const kWhite = Colors.white;

// --- DATA MODELS ---

class Category {
  final String id;
  final String name;
  final String iconEmoji;

  Category({
    required this.id,
    required this.name,
    required this.iconEmoji,
  });

  factory Category.fromMap(Map<String, dynamic> data) {
    return Category(
      id: data['id'] ?? '',
      name: data['name'] ?? '',
      iconEmoji: data['iconEmoji'] ?? '',
    );
  }
}

class Product {
  final String id;
  final String name;
  final String description;
  final double price;
  final String unit;
  final String imageUrl;
  final double rating;
  final bool isDiscount;
  final String categoryId; // <--- NEW: LINKS PRODUCT TO CATEGORY

  Product({
    required this.id,
    required this.name,
    required this.description,
    required this.price,
    required this.unit,
    required this.imageUrl,
    this.rating = 4.5,
    this.isDiscount = false,
    required this.categoryId, // <--- REQUIRED
  });

  // Convert from Firebase (Map) to App (Product)
  factory Product.fromMap(Map<String, dynamic> data) {
    return Product(
      id: data['id'] ?? '',
      name: data['name'] ?? 'Unknown',
      description: data['description'] ?? '',
      price: (data['price'] is int)
          ? (data['price'] as int).toDouble()
          : (data['price'] ?? 0.0),
      unit: data['unit'] ?? 'pc',
      imageUrl: data['imageUrl'] ?? '',
      rating: (data['rating'] is int)
          ? (data['rating'] as int).toDouble()
          : (data['rating'] ?? 4.5),
      isDiscount: data['isDiscount'] ?? false,
      categoryId: data['categoryId'] ?? '1', // Default to Fruit if missing
    );
  }

  // Convert from App (Product) to Firebase (Map) - NEEDED FOR SEEDER
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'description': description,
      'price': price,
      'unit': unit,
      'imageUrl': imageUrl,
      'rating': rating,
      'isDiscount': isDiscount,
      'categoryId': categoryId,
    };
  }
}

// --- MOCK DATA ---

final List<Category> mockCategories = [
  Category(id: '1', name: 'Fruits', iconEmoji: '🍎'),
  Category(id: '2', name: 'Veggies', iconEmoji: '🥦'),
  Category(id: '3', name: 'Dairy', iconEmoji: '🧀'),
  Category(id: '4', name: 'Bread', iconEmoji: '🍞'),
  Category(id: '5', name: 'Meat', iconEmoji: '🥩'),
  Category(id: '6', name: 'Drinks', iconEmoji: '🥤'),
];

// UPDATED WITH CATEGORY IDs
final List<Product> mockProducts = [
  Product(
    id: '101',
    name: 'Organic Bananas',
    description: 'Fresh tropical bananas from Ecuador.',
    price: 1.99,
    unit: 'kg',
    imageUrl: 'https://images.unsplash.com/photo-1603833665858-e61d17a86224?ixlib=rb-1.2.1&auto=format&fit=crop&w=500&q=60',
    rating: 4.8,
    categoryId: '1', // FRUIT
  ),
  Product(
    id: '102',
    name: 'Red Apple',
    description: 'Sweet and crunchy red apples.',
    price: 2.50,
    unit: 'kg',
    imageUrl: 'https://images.unsplash.com/photo-1560806887-1e4cd0b6cbd6?ixlib=rb-1.2.1&auto=format&fit=crop&w=500&q=60',
    rating: 4.5,
    isDiscount: true,
    categoryId: '1', // FRUIT
  ),
  Product(
    id: '103',
    name: 'Fresh Milk',
    description: 'Full cream milk, 100% natural.',
    price: 1.20,
    unit: 'L',
    imageUrl: 'https://images.unsplash.com/photo-1563636619-e9143da7973b?ixlib=rb-1.2.1&auto=format&fit=crop&w=500&q=60',
    rating: 4.9,
    categoryId: '3', // DAIRY
  ),
  Product(
    id: '104',
    name: 'Cheddar Cheese',
    description: 'Aged cheddar cheese block.',
    price: 5.50,
    unit: 'pc',
    imageUrl: 'https://images.unsplash.com/photo-1618160702438-9b02ab6515c9?ixlib=rb-1.2.1&auto=format&fit=crop&w=500&q=60',
    rating: 4.7,
    categoryId: '3', // DAIRY
  ),
  Product(
    id: '105',
    name: 'Sourdough Bread',
    description: 'Freshly baked sourdough bread.',
    price: 3.99,
    unit: 'pc',
    imageUrl: 'https://images.unsplash.com/photo-1509440159596-0249088772ff?ixlib=rb-1.2.1&auto=format&fit=crop&w=500&q=60',
    categoryId: '4', // BREAD
  ),
  Product(
    id: '106',
    name: 'Avocado',
    description: 'Ripe and ready to eat avocados.',
    price: 1.50,
    unit: 'pc',
    imageUrl: 'https://images.unsplash.com/photo-1519162808019-7de1683fa2ad?ixlib=rb-1.2.1&auto=format&fit=crop&w=500&q=60',
    rating: 4.9,
    isDiscount: true,
    categoryId: '2', // VEGGIES
  ),
];