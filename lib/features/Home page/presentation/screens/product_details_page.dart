import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../../data/home_page_model.dart';

class ProductDetailsPage extends StatefulWidget {
  final Product product;

  const ProductDetailsPage({Key? key, required this.product}) : super(key: key);

  @override
  State<ProductDetailsPage> createState() => _ProductDetailsPageState();
}

class _ProductDetailsPageState extends State<ProductDetailsPage> {
  int _quantity = 1;

  // --- ADD TO CART FUNCTION ---
  Future<void> _addToCart() async {
    final user = FirebaseAuth.instance.currentUser;
    if (user == null) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text("Please login first")));
      return;
    }

    try {
      final cartRef = FirebaseFirestore.instance
          .collection('users')
          .doc(user.uid)
          .collection('cart')
          .doc(widget.product.id);

      final docSnapshot = await cartRef.get();

      if (docSnapshot.exists) {
        // Item exists, update quantity
        int currentQty = docSnapshot.data()?['quantity'] ?? 0;
        await cartRef.update({'quantity': currentQty + _quantity});
      } else {
        // New item, set data
        await cartRef.set({
          'id': widget.product.id,
          'name': widget.product.name,
          'price': widget.product.price,
          'imageUrl': widget.product.imageUrl,
          'unit': widget.product.unit,
          'quantity': _quantity,
          'addedAt': FieldValue.serverTimestamp(),
        });
      }

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text("Added $_quantity ${widget.product.name} to basket"),
            backgroundColor: kSecondaryBlue,
          ),
        );
      }
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Error: $e")));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kPrimaryYellow,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: Padding(
          padding: const EdgeInsets.all(8.0),
          child: CircleAvatar(
            backgroundColor: Colors.white,
            child: IconButton(
              icon: const Icon(Icons.arrow_back, color: kSecondaryBlue),
              onPressed: () => Navigator.pop(context),
            ),
          ),
        ),
      ),
      body: Column(
        children: [
          Expanded(
            flex: 4,
            child: Stack(
              alignment: Alignment.center,
              children: [
                Positioned(
                  child: Container(
                    height: 300,
                    width: 300,
                    decoration: BoxDecoration(

                      // shape: BoxShape.circle,
                      // border: Border.all(color: kSecondaryBlue.withOpacity(0.1), width: 2),
                    ),
                  ),
                ),
                  Hero(
                    tag: widget.product.id,
                    child: Image.network(widget.product.imageUrl, fit: BoxFit.contain, height: 250),
                  ),

              ],
            ),
          ),
          Expanded(
            flex: 6,
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.all(24),
              decoration: const BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.vertical(top: Radius.circular(40)),
                border: Border(top: BorderSide(color: kSecondaryBlue, width: 2)),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: Text(
                          widget.product.name,
                          style: GoogleFonts.poppins(fontSize: 28, fontWeight: FontWeight.bold, color: kSecondaryBlue),
                        ),
                      ),
                      Text(
                        "\$${widget.product.price}",
                        style: GoogleFonts.poppins(fontSize: 24, fontWeight: FontWeight.bold, color: kSecondaryBlue),
                      )
                    ],
                  ),
                  const SizedBox(height: 8),
                  Text("1 ${widget.product.unit} approx.", style: GoogleFonts.lato(fontSize: 16, color: Colors.grey[600])),
                  const SizedBox(height: 24),

                  // Quantity
                  Row(
                    children: [
                      _buildQtyBtn(Icons.remove, () { if (_quantity > 1) setState(() => _quantity--); }),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 20),
                        child: Text("$_quantity ${widget.product.unit}", style: GoogleFonts.poppins(fontSize: 20, fontWeight: FontWeight.bold, color: kSecondaryBlue)),
                      ),
                      _buildQtyBtn(Icons.add, () { setState(() => _quantity++); }),
                    ],
                  ),

                  const SizedBox(height: 30),
                  Text("About this product", style: GoogleFonts.poppins(fontSize: 18, fontWeight: FontWeight.w700, color: kSecondaryBlue)),
                  const SizedBox(height: 10),
                  Text(widget.product.description, style: GoogleFonts.lato(fontSize: 15, height: 1.5, color: Colors.grey[700])),
                  const Spacer(),

                  // Add to Cart Button
                  SizedBox(
                    width: double.infinity,
                    height: 60,
                    child: ElevatedButton(
                      onPressed: _addToCart, // Connected Logic
                      style: ElevatedButton.styleFrom(
                        backgroundColor: kSecondaryBlue,
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                      ),
                      child: Text("Add to Cart", style: GoogleFonts.poppins(fontSize: 18, fontWeight: FontWeight.bold, color: kPrimaryYellow)),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildQtyBtn(IconData icon, VoidCallback onTap) {
    return InkWell(
      onTap: onTap,
      child: Container(
        width: 45, height: 45,
        decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12), border: Border.all(color: kSecondaryBlue.withOpacity(0.2))),
        child: Icon(icon, color: kSecondaryBlue),
      ),
    );
  }
}