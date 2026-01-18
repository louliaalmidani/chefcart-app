import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:untitled10/features/Home%20page/presentation/screens/cart_screen.dart';
import 'package:untitled10/features/Home%20page/presentation/screens/product_details_page.dart';
import 'package:untitled10/features/Home%20page/presentation/screens/profile_screen.dart';
import 'package:untitled10/features/Home%20page/presentation/widgets/home_page_widgets.dart';
import '../../../SmartrChef/presentation/screens/smart_chef_screen.dart';
import '../../data/home_page_model.dart' hide kSecondaryBlue, kPrimaryYellow;
import 'category_products_screen.dart';
import 'explore_screen.dart';
import 'favorites_screen.dart';
import 'all_products_screen.dart'; // Ensure you created this from previous steps

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  // Search State
  String _searchQuery = "";
  // Favorites State
  Set<String> _favoriteIds = {};

  final String? userId = FirebaseAuth.instance.currentUser?.uid;

  @override
  void initState() {
    super.initState();
    _listenToFavorites();
  }

  // 1. LISTEN TO FIREBASE FAVORITES
  void _listenToFavorites() {
    if (userId != null) {
      FirebaseFirestore.instance
          .collection('users')
          .doc(userId)
          .collection('favorites')
          .snapshots()
          .listen((snapshot) {
        setState(() {
          _favoriteIds = snapshot.docs.map((doc) => doc.id).toSet();
        });
      });
    }
  }

  // 2. TOGGLE FAVORITE IN FIREBASE
  Future<void> _toggleFavorite(String productId) async {
    if (userId == null) return;

    final favRef = FirebaseFirestore.instance
        .collection('users')
        .doc(userId)
        .collection('favorites')
        .doc(productId);

    if (_favoriteIds.contains(productId)) {
      await favRef.delete(); // Remove (Empty Heart)
    } else {
      await favRef.set({'addedAt': FieldValue.serverTimestamp()}); // Add (Full Heart)
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kPrimaryYellow,
      body: SafeArea(
        child: Column(
          children: [
            // --- TOP SECTION ---
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 20, 20, 10),
              child: Column(
                children: [
                  _buildUniqueHeader(),
                  const SizedBox(height: 20),
                  // Active Search Bar
                  MarketSearchBar(
                    onChanged: (value) {
                      setState(() {
                        _searchQuery = value.toLowerCase();
                      });
                    },
                  ),
                  // In home_page_screen.dart, inside the Column...

// ... MarketSearchBar(),
                  const SizedBox(height: 15),

// --- NEW SMART CHEF BUTTON ---
                  GestureDetector(
                    onTap: () {
                      Navigator.push(context, MaterialPageRoute(builder: (_) => const SmartChefScreen()));
                    },
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                      decoration: BoxDecoration(
                        gradient: const LinearGradient(colors: [Color(0xFF2A3B75), kSecondaryBlue]),
                        borderRadius: BorderRadius.circular(16),
                        boxShadow: [BoxShadow(color: kSecondaryBlue.withOpacity(0.3), blurRadius: 8, offset: const Offset(0, 4))],
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text("AI Smart Chef 👨‍🍳", style: GoogleFonts.poppins(color: kPrimaryYellow, fontWeight: FontWeight.bold, fontSize: 16)),
                              Text("Cook with what you have!", style: GoogleFonts.lato(color: Colors.white70, fontSize: 12)),
                            ],
                          ),
                          const Icon(Icons.arrow_forward, color: Colors.white),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),

            // --- SCROLLABLE CONTENT ---
            Expanded(
              child: SingleChildScrollView(
                physics: const BouncingScrollPhysics(),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 20),

                    // Categories (Streamed)
                    _buildCategoriesStream(),

                    const SizedBox(height: 25),

                    // --- MARKET SHELF ---
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                      child: Column(
                        children: [
                          _buildHighContrastBanner(),
                          const SizedBox(height: 30),

                          // Best Selling Header
                          SectionTitle(
                              title: "Fresh Arrivals",
                              onSeeAll: () {
                                Navigator.push(context, MaterialPageRoute(builder: (_) => const AllProductsScreen()));
                              }
                          ),
                          const SizedBox(height: 15),

                          // THE PRODUCTS STREAM (Replaces Mock Data)
                          _buildProductsStream(),

                          const SizedBox(height: 100),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),

      // Floating Action Button
      floatingActionButton: SizedBox(
        height: 70,
        width: 70,
        child: FloatingActionButton(
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => const CartScreen()),
            );
          },
          backgroundColor: kSecondaryBlue,
          elevation: 0,
          shape: const CircleBorder(),
          child: Stack(
            alignment: Alignment.center,
            children: [
              const Icon(Icons.shopping_bag_outlined, color: kPrimaryYellow, size: 30),
              Positioned(
                top: 14,
                right: 12,
                child: Container(
                  height: 10,
                  width: 10,
                  decoration: const BoxDecoration(color: Colors.red, shape: BoxShape.circle),
                ),
              )
            ],
          ),
        ),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,

      bottomNavigationBar: _buildCustomBottomBar(),
    );
  }

  // --- STREAM BUILDERS ---

  Widget _buildCategoriesStream() {
    return StreamBuilder<QuerySnapshot>(
      stream: FirebaseFirestore.instance.collection('categories').snapshots(),
      builder: (context, snapshot) {
        if (!snapshot.hasData) return const Center(child: CircularProgressIndicator());

        final categories = snapshot.data!.docs.map((doc) {
          return Category.fromMap(doc.data() as Map<String, dynamic>);
        }).toList();

        return SizedBox(
          height: 110,
          child: GestureDetector(
            child: ListView.builder(
              padding: const EdgeInsets.only(left: 20),
              scrollDirection: Axis.horizontal,
              itemCount: categories.length,
              itemBuilder: (context, index) {
                return
                  CategoryCard(
                  category: categories[index],
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => CategoryProductsScreen(
                          categoryId: categories[index].id,
                          categoryName: categories[index].name,
                        ),
                      ),
                    );
                  },
                );
              },
            ),
          ),
        );
      },
    );
  }

  Widget _buildProductsStream() {
    return StreamBuilder<QuerySnapshot>(
      stream: FirebaseFirestore.instance.collection('products').snapshots(),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(child: CircularProgressIndicator());
        }
        if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
          return const Text("No products found.");
        }

        // Convert and Filter (Search Logic)
        final products = snapshot.data!.docs.map((doc) {
          return Product.fromMap(doc.data() as Map<String, dynamic>);
        }).where((p) {
          return p.name.toLowerCase().contains(_searchQuery);
        }).toList();

        if (products.isEmpty) return const Text("No matches found.");

        return GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: products.length,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            childAspectRatio: 0.7,
            crossAxisSpacing: 15,
            mainAxisSpacing: 15,
          ),
          itemBuilder: (context, index) {
            final product = products[index];
            final isFav = _favoriteIds.contains(product.id);

            return ProductCard(
              product: product,
              isFavorite: isFav, // Pass the real status
              onTap: () {
                Navigator.push(context, MaterialPageRoute(builder: (_) => ProductDetailsPage(product: product)));
              },
              onFavoriteToggle: () {
                _toggleFavorite(product.id); // Pass the logic
              },
            );
          },
        );
      },
    );
  }

  // --- OTHER WIDGETS ---

  Widget _buildUniqueHeader() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Your Market",
              style: GoogleFonts.lato(
                fontSize: 14,
                fontWeight: FontWeight.bold,
                color: kSecondaryBlue.withOpacity(0.6),
                letterSpacing: 1.0,
              ),
            ),
            Text(
              "Hello, User",
              style: GoogleFonts.poppins(
                fontSize: 26,
                fontWeight: FontWeight.w800,
                color: kSecondaryBlue,
              ),
            ),
          ],
        ),
        Container(
          padding: const EdgeInsets.all(2),
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            border: Border.all(color: kSecondaryBlue, width: 2),
          ),
          child: const CircleAvatar(
            radius: 22,
            backgroundImage: NetworkImage("https://i.pravatar.cc/150?img=12"),
            backgroundColor: Colors.white,
          ),
        )
      ],
    );
  }

  Widget _buildHighContrastBanner() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 24),
      decoration: BoxDecoration(
          color: kSecondaryBlue,
          borderRadius: BorderRadius.circular(24),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.1),
              offset: const Offset(0, 10),
              blurRadius: 20,
            )
          ]
      ),
      child: Row(
        children: [
          Expanded(
            flex: 2,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                  decoration: BoxDecoration(
                    color: kPrimaryYellow,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: const Text(
                    "WEEKLY DEAL",
                    style: TextStyle(fontSize: 10, fontWeight: FontWeight.w900, color: kSecondaryBlue),
                  ),
                ),
                const SizedBox(height: 12),
                const Text(
                  "50% OFF\nAvocados",
                  style: TextStyle(
                    color: kPrimaryYellow,
                    fontSize: 24,
                    fontWeight: FontWeight.w900,
                    height: 1.0,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  "Order now for fast delivery",
                  style: TextStyle(
                    color: Colors.white.withOpacity(0.8),
                    fontSize: 12,
                  ),
                ),
              ],
            ),
          ),
          const Expanded(
            flex: 1,
            child: Icon(Icons.local_shipping_outlined, size: 80, color: Colors.white10),
          )
        ],
      ),
    );
  }

  Widget _buildCustomBottomBar() {
    return BottomAppBar(
      color: Colors.white,
      shape: const CircularNotchedRectangle(),
      notchMargin: 8,
      elevation: 10,
      child: SizedBox(
        height: 60,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            IconButton(
                icon: const Icon(Icons.home, color: kSecondaryBlue, size: 28),
                onPressed: () {}
            ),
            IconButton(
                icon: const Icon(Icons.search, color: Colors.grey, size: 28),
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => const ExploreScreen()),
                  );
                }
            ),
            const SizedBox(width: 40),
            // --- FIX: BUTTON NOW NAVIGATES TO FAVORITES ---
            IconButton(
                icon: const Icon(Icons.favorite_border, color: Colors.grey, size: 28),
                onPressed: () {
                  Navigator.push(context, MaterialPageRoute(builder: (_) => const FavoritesScreen()));
                }
            ),
            IconButton(
                icon: const Icon(Icons.person_outline, color: Colors.grey, size: 28),
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => const ProfileScreen()),
                  );
                }
            ),
          ],
        ),
      ),
    );
  }
}