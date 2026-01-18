import 'package:cloud_firestore/cloud_firestore.dart';
// We import your data model to get the mockProducts and mockCategories lists
// Ensure this path matches your project structure exactly.
// Based on your profile screen, your models seem to be here:
import 'package:untitled10/features/Home page/data/home_page_model.dart';

class DatabaseSeeder {
  final FirebaseFirestore _db = FirebaseFirestore.instance;

  Future<void> uploadMockProducts() async {
    print("--- STARTING UPLOAD ---");

    // 1. Upload Categories
    // We create a collection called 'categories' in Firestore
    final categoriesCollection = _db.collection('categories');

    for (var cat in mockCategories) {
      // .doc(cat.id) ensures we use the exact ID from our model instead of a random one
      await categoriesCollection.doc(cat.id).set({
        'id': cat.id,
        'name': cat.name,
        'iconEmoji': cat.iconEmoji,
      });
      print("Uploaded Category: ${cat.name}");
    }

    // 2. Upload Products
    // We create a collection called 'products' in Firestore
    final productsCollection = _db.collection('products');

    for (var prod in mockProducts) {
      await productsCollection.doc(prod.id).set({
        'id': prod.id,
        'name': prod.name,
        'description': prod.description,
        'price': prod.price,
        'unit': prod.unit,
        'imageUrl': prod.imageUrl,
        'rating': prod.rating,
        'isDiscount': prod.isDiscount,
      });
      print("Uploaded Product: ${prod.name}");
    }

    print("--- DATA UPLOADED SUCCESSFULLY ---");
  }
}