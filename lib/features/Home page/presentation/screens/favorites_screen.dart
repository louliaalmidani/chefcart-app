import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../data/home_page_model.dart';
import '../widgets/home_page_widgets.dart';
import 'product_details_page.dart';

class FavoritesScreen extends StatelessWidget {
  const FavoritesScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final userId = FirebaseAuth.instance.currentUser?.uid;

    if (userId == null) return const Scaffold(body: Center(child: Text("Please Login")));

    return Scaffold(
      backgroundColor: kPrimaryYellow,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,
        title: Text(
          "My Favorites",
          style: GoogleFonts.poppins(color: kSecondaryBlue, fontWeight: FontWeight.bold),
        ),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: kSecondaryBlue),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: StreamBuilder<QuerySnapshot>(
        // 1. Listen to the user's favorites collection
        stream: FirebaseFirestore.instance
            .collection('users')
            .doc(userId)
            .collection('favorites')
            .snapshots(),
        builder: (context, favSnapshot) {
          if (!favSnapshot.hasData) return const Center(child: CircularProgressIndicator());

          if (favSnapshot.data!.docs.isEmpty) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.favorite_border, size: 60, color: Colors.grey),
                  const SizedBox(height: 10),
                  Text("No favorites yet", style: GoogleFonts.poppins(color: kSecondaryBlue)),
                ],
              ),
            );
          }

          // 2. Get the list of Favorite IDs
          final favoriteIds = favSnapshot.data!.docs.map((doc) => doc.id).toList();

          // 3. Fetch the actual product details from the 'products' collection
          // Note: Firestore 'whereIn' is limited to 10 items.
          // For a robust app, we should fetch products individually or store product details in favorites.
          // For simplicity in this shop, we will fetch ALL products and filter locally (Okay for small shops < 500 items).
          return StreamBuilder<QuerySnapshot>(
            stream: FirebaseFirestore.instance.collection('products').snapshots(),
            builder: (context, productSnapshot) {
              if (!productSnapshot.hasData) return const Center(child: CircularProgressIndicator());

              // Filter products that match our favorite IDs
              final favoriteProducts = productSnapshot.data!.docs
                  .map((doc) => Product.fromMap(doc.data() as Map<String, dynamic>))
                  .where((product) => favoriteIds.contains(product.id))
                  .toList();

              return GridView.builder(
                padding: const EdgeInsets.all(20),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  childAspectRatio: 0.7,
                  crossAxisSpacing: 15,
                  mainAxisSpacing: 15,
                ),
                itemCount: favoriteProducts.length,
                itemBuilder: (context, index) {
                  final product = favoriteProducts[index];
                  return ProductCard(
                    product: product,
                    isFavorite: true, // It is in the fav screen, so it is true
                    onTap: () {
                      Navigator.push(context, MaterialPageRoute(builder: (_) => ProductDetailsPage(product: product)));
                    },
                    onFavoriteToggle: () {
                      // Remove from favorites
                      FirebaseFirestore.instance
                          .collection('users')
                          .doc(userId)
                          .collection('favorites')
                          .doc(product.id)
                          .delete();
                    },
                  );
                },
              );
            },
          );
        },
      ),
    );
  }
}