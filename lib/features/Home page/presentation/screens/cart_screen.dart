import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:untitled10/features/Home%20page/presentation/screens/checkout.dart';
import '../../data/home_page_model.dart';

class CartScreen extends StatefulWidget {
  const CartScreen({Key? key}) : super(key: key);

  @override
  State<CartScreen> createState() => _CartScreenState();
}

class _CartScreenState extends State<CartScreen> {
  final userId = FirebaseAuth.instance.currentUser?.uid;

  // --- CART ACTIONS ---

  Future<void> _updateQuantity(String productId, int currentQty, int change) async {
    if (userId == null) return;

    final docRef = FirebaseFirestore.instance
        .collection('users')
        .doc(userId)
        .collection('cart')
        .doc(productId);

    if (currentQty + change < 1) {
      // If quantity goes below 1, remove item
      await docRef.delete();
    } else {
      await docRef.update({'quantity': currentQty + change});
    }
  }

  Future<void> _removeItem(String productId) async {
    if (userId == null) return;
    await FirebaseFirestore.instance
        .collection('users')
        .doc(userId)
        .collection('cart')
        .doc(productId)
        .delete();
  }

  @override
  Widget build(BuildContext context) {
    if (userId == null) {
      return const Scaffold(body: Center(child: Text("Please log in")));
    }

    return Scaffold(
      backgroundColor: kPrimaryYellow,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: kSecondaryBlue),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          "My Basket",
          style: GoogleFonts.poppins(color: kSecondaryBlue, fontWeight: FontWeight.bold),
        ),
      ),
      body: StreamBuilder<QuerySnapshot>(
        stream: FirebaseFirestore.instance
            .collection('users')
            .doc(userId)
            .collection('cart')
            .snapshots(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
            return _buildEmptyState();
          }

          final cartDocs = snapshot.data!.docs;

          // Calculate Totals
          double subtotal = 0;
          for (var doc in cartDocs) {
            final data = doc.data() as Map<String, dynamic>;
            subtotal += (data['price'] ?? 0) * (data['quantity'] ?? 1);
          }
          final double deliveryFee = 2.50;
          final double total = subtotal + deliveryFee;

          return Column(
            children: [
              // --- CART LIST ---
              Expanded(
                child: ListView.separated(
                  padding: const EdgeInsets.all(20),
                  itemCount: cartDocs.length,
                  separatorBuilder: (c, i) => const SizedBox(height: 16),
                  itemBuilder: (context, index) {
                    final data = cartDocs[index].data() as Map<String, dynamic>;
                    final productId = cartDocs[index].id;

                    // Construct a Cart Item manually from Firestore data
                    return _buildCartItem(
                      productId: productId,
                      name: data['name'] ?? 'Product',
                      price: (data['price'] ?? 0).toDouble(),
                      imageUrl: data['imageUrl'] ?? '',
                      unit: data['unit'] ?? 'pc',
                      quantity: data['quantity'] ?? 1,
                    );
                  },
                ),
              ),

              // --- CHECKOUT SUMMARY ---
              _buildCheckoutSection(subtotal, deliveryFee, total),
            ],
          );
        },
      ),
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.shopping_basket_outlined, size: 80, color: kSecondaryBlue.withOpacity(0.3)),
          const SizedBox(height: 16),
          Text(
            "Your basket is empty",
            style: GoogleFonts.poppins(fontSize: 18, color: kSecondaryBlue.withOpacity(0.5)),
          ),
        ],
      ),
    );
  }

  Widget _buildCartItem({
    required String productId,
    required String name,
    required double price,
    required String imageUrl,
    required String unit,
    required int quantity,
  }) {
    return Dismissible(
      key: Key(productId),
      direction: DismissDirection.endToStart,
      background: Container(
        padding: const EdgeInsets.only(right: 20),
        decoration: BoxDecoration(color: Colors.redAccent, borderRadius: BorderRadius.circular(16)),
        alignment: Alignment.centerRight,
        child: const Icon(Icons.delete, color: Colors.white),
      ),
      onDismissed: (direction) => _removeItem(productId),
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: kSecondaryBlue.withOpacity(0.1), width: 1.5),
        ),
        child: Row(
          children: [
            // Image
            Container(
              height: 70,
              width: 70,
              decoration: BoxDecoration(color: Colors.grey[50], borderRadius: BorderRadius.circular(12)),
              child: Image.network(imageUrl, fit: BoxFit.contain, errorBuilder: (c, o, s) => const Icon(Icons.broken_image)),
            ),
            const SizedBox(width: 16),
            // Info
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(name, style: GoogleFonts.poppins(fontWeight: FontWeight.bold, color: kSecondaryBlue, fontSize: 14)),
                  Text("$unit • \$${price.toStringAsFixed(2)}", style: GoogleFonts.lato(color: Colors.grey, fontSize: 12)),
                ],
              ),
            ),
            // Quantity Controls
            Container(
              decoration: BoxDecoration(
                color: kPrimaryYellow,
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: kSecondaryBlue.withOpacity(0.2)),
              ),
              child: Row(
                children: [
                  _iconBtn(Icons.remove, () => _updateQuantity(productId, quantity, -1)),
                  Text("$quantity", style: GoogleFonts.poppins(fontWeight: FontWeight.bold, color: kSecondaryBlue)),
                  _iconBtn(Icons.add, () => _updateQuantity(productId, quantity, 1)),
                ],
              ),
            )
          ],
        ),
      ),
    );
  }

  Widget _iconBtn(IconData icon, VoidCallback onTap) {
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
        child: Icon(icon, size: 16, color: kSecondaryBlue),
      ),
    );
  }

  Widget _buildCheckoutSection(double subtotal, double deliveryFee, double total) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(30)),
        border: Border(top: BorderSide(color: kSecondaryBlue, width: 2)),
      ),
      child: Column(
        children: [
          _rowSummary("Subtotal", subtotal),
          const SizedBox(height: 8),
          _rowSummary("Delivery Fee", deliveryFee),
          const Padding(padding: EdgeInsets.symmetric(vertical: 16), child: Divider(color: Colors.grey)),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text("Total", style: GoogleFonts.poppins(fontSize: 20, fontWeight: FontWeight.bold, color: kSecondaryBlue)),
              Text("\$${total.toStringAsFixed(2)}", style: GoogleFonts.poppins(fontSize: 24, fontWeight: FontWeight.w800, color: kSecondaryBlue)),
            ],
          ),
          const SizedBox(height: 24),
          SizedBox(
            width: double.infinity,
            height: 60,
            child: ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => CheckoutScreen(totalAmount: total),
                  ),
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: kSecondaryBlue,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
              ),
              child: Text("Checkout Now", style: GoogleFonts.poppins(fontSize: 18, fontWeight: FontWeight.bold, color: kPrimaryYellow)),
            ),
          )
        ],
      ),
    );
  }

  Widget _rowSummary(String title, double value) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(title, style: GoogleFonts.lato(color: Colors.grey[600], fontSize: 16)),
        Text("\$${value.toStringAsFixed(2)}", style: GoogleFonts.lato(fontWeight: FontWeight.bold, color: kSecondaryBlue, fontSize: 16)),
      ],
    );
  }
}