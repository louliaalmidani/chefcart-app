
//////////////////////////////////////////////////////////////////////////////////////
// import 'package:flutter/material.dart';
// import 'package:google_fonts/google_fonts.dart';
// import '../../../../services/openrouter_service.dart';
//
// const kPrimaryYellow = Color(0xFFffff99);
// const kSecondaryBlue = Color(0xff1d2763);
//
// class SmartChefScreen extends StatefulWidget {
//   const SmartChefScreen({super.key});
//
//   @override
//   State<SmartChefScreen> createState() => _SmartChefScreenState();
// }
//
// class _SmartChefScreenState extends State<SmartChefScreen> {
//   final TextEditingController _ingredientsController = TextEditingController();
//   final OpenRouterService _aiService = OpenRouterService();
//
//   // We store the structured recipe here
//   Map<String, dynamic>? _recipeData;
//   bool _isLoading = false;
//   String? _errorMessage;
//
//   void _generateRecipe() async {
//     if (_ingredientsController.text.trim().isEmpty) return;
//
//     setState(() {
//       _isLoading = true;
//       _recipeData = null;
//       _errorMessage = null;
//     });
//
//     FocusScope.of(context).unfocus();
//
//     try {
//       final data = await _aiService.generateRecipe(_ingredientsController.text);
//       setState(() {
//         _recipeData = data;
//       });
//     } catch (e) {
//       setState(() {
//         _errorMessage = e.toString();
//       });
//     } finally {
//       setState(() {
//         _isLoading = false;
//       });
//     }
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: kPrimaryYellow,
//       appBar: AppBar(
//         title: Text("AI Smart Chef 👨‍🍳", style: GoogleFonts.poppins(color: kSecondaryBlue, fontWeight: FontWeight.bold)),
//         centerTitle: true,
//         backgroundColor: Colors.transparent,
//         elevation: 0,
//         leading: IconButton(
//           icon: const Icon(Icons.arrow_back_ios, color: kSecondaryBlue),
//           onPressed: () => Navigator.pop(context),
//         ),
//       ),
//       body: SingleChildScrollView(
//         padding: const EdgeInsets.all(20),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.stretch,
//           children: [
//             // --- INPUT SECTION ---
//             // Hide input if recipe is generated to focus on content (Professional feel)
//             if (_recipeData == null) ...[
//               _buildInputCard(),
//             ],
//
//             const SizedBox(height: 20),
//
//             // --- STATES ---
//             if (_isLoading)
//               const Center(child: CircularProgressIndicator(color: kSecondaryBlue)),
//
//             if (_errorMessage != null)
//               Container(
//                 padding: const EdgeInsets.all(16),
//                 decoration: BoxDecoration(
//                   color: Colors.red.withOpacity(0.1),
//                   borderRadius: BorderRadius.circular(12),
//                   border: Border.all(color: Colors.red),
//                 ),
//                 child: Text(_errorMessage!, style: const TextStyle(color: Colors.red)),
//               ),
//
//             // --- RESULT SECTION (Professional UI) ---
//             if (_recipeData != null)
//               _buildProfessionalRecipeCard(_recipeData!),
//           ],
//         ),
//       ),
//     );
//   }
//
//   Widget _buildInputCard() {
//     return Container(
//       padding: const EdgeInsets.all(20),
//       decoration: BoxDecoration(
//         color: Colors.white,
//         borderRadius: BorderRadius.circular(20),
//         border: Border.all(color: kSecondaryBlue.withOpacity(0.1), width: 1.5),
//         boxShadow: [
//           BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10, offset: const Offset(0, 5))
//         ],
//       ),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Text("What's in your fridge?", style: GoogleFonts.poppins(fontSize: 16, fontWeight: FontWeight.w600, color: kSecondaryBlue)),
//           const SizedBox(height: 10),
//           TextField(
//             controller: _ingredientsController,
//             maxLines: 3,
//             decoration: InputDecoration(
//               hintText: "e.g. Chicken, Rice, Tomato...",
//               hintStyle: GoogleFonts.lato(color: Colors.grey),
//               filled: true,
//               fillColor: Colors.grey[50],
//               border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide.none),
//             ),
//           ),
//           const SizedBox(height: 20),
//           SizedBox(
//             width: double.infinity,
//             height: 50,
//             child: ElevatedButton.icon(
//               onPressed: _isLoading ? null : _generateRecipe,
//               icon: const Icon(Icons.auto_awesome, color: kPrimaryYellow),
//               label: Text("Generate Professional Recipe", style: GoogleFonts.poppins(fontWeight: FontWeight.bold, color: kPrimaryYellow)),
//               style: ElevatedButton.styleFrom(
//                 backgroundColor: kSecondaryBlue,
//                 shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
//               ),
//             ),
//           )
//         ],
//       ),
//     );
//   }
//
//   Widget _buildProfessionalRecipeCard(Map<String, dynamic> data) {
//     return Column(
//       children: [
//         // 1. Title & Meta Data
//         Container(
//           padding: const EdgeInsets.all(20),
//           decoration: BoxDecoration(
//             color: Colors.white,
//             borderRadius: BorderRadius.circular(24),
//             boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 15)],
//           ),
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               Text(
//                 data['title'] ?? "Delicious Recipe",
//                 style: GoogleFonts.poppins(fontSize: 24, fontWeight: FontWeight.w800, color: kSecondaryBlue),
//               ),
//               const SizedBox(height: 12),
//               Row(
//                 children: [
//                   _metaChip(Icons.timer_outlined, data['prep_time'] ?? "N/A"),
//                   const SizedBox(width: 10),
//                   _metaChip(Icons.local_fire_department_outlined, data['calories'] ?? "N/A", isRed: true),
//                 ],
//               )
//             ],
//           ),
//         ),
//
//         const SizedBox(height: 20),
//
//         // 2. Ingredients List
//         Container(
//           padding: const EdgeInsets.all(20),
//           decoration: BoxDecoration(
//             color: Colors.white,
//             borderRadius: BorderRadius.circular(24),
//           ),
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               Row(
//                 children: [
//                   const Icon(Icons.shopping_basket_outlined, color: kSecondaryBlue),
//                   const SizedBox(width: 10),
//                   Text("Ingredients", style: GoogleFonts.poppins(fontSize: 18, fontWeight: FontWeight.bold, color: kSecondaryBlue)),
//                 ],
//               ),
//               const Divider(),
//               const SizedBox(height: 10),
//               ListView.builder(
//                 shrinkWrap: true,
//                 physics: const NeverScrollableScrollPhysics(),
//                 itemCount: (data['ingredients'] as List).length,
//                 itemBuilder: (context, index) {
//                   final ing = data['ingredients'][index];
//                   final isMissing = ing['is_missing'] ?? false;
//                   return Padding(
//                     padding: const EdgeInsets.symmetric(vertical: 6),
//                     child: Row(
//                       mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                       children: [
//                         Row(
//                           children: [
//                             Icon(
//                               isMissing ? Icons.warning_amber_rounded : Icons.check_circle_outline,
//                               color: isMissing ? Colors.orange : Colors.green,
//                               size: 20,
//                             ),
//                             const SizedBox(width: 10),
//                             Text(
//                                 ing['item'],
//                                 style: GoogleFonts.lato(
//                                     fontSize: 16,
//                                     fontWeight: FontWeight.w500,
//                                     color: isMissing ? Colors.orange : Colors.black87
//                                 )
//                             ),
//                           ],
//                         ),
//                         Text(ing['amount'], style: GoogleFonts.lato(color: Colors.grey, fontWeight: FontWeight.bold)),
//                       ],
//                     ),
//                   );
//                 },
//               ),
//             ],
//           ),
//         ),
//
//         const SizedBox(height: 20),
//
//         // 3. Cooking Steps
//         Container(
//           padding: const EdgeInsets.all(20),
//           decoration: BoxDecoration(
//             color: Colors.white,
//             borderRadius: BorderRadius.circular(24),
//           ),
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               Text("Instructions", style: GoogleFonts.poppins(fontSize: 18, fontWeight: FontWeight.bold, color: kSecondaryBlue)),
//               const SizedBox(height: 15),
//               ListView.builder(
//                 shrinkWrap: true,
//                 physics: const NeverScrollableScrollPhysics(),
//                 itemCount: (data['instructions'] as List).length,
//                 itemBuilder: (context, index) {
//                   return Padding(
//                     padding: const EdgeInsets.only(bottom: 15),
//                     child: Row(
//                       crossAxisAlignment: CrossAxisAlignment.start,
//                       children: [
//                         Container(
//                           width: 25, height: 25,
//                           alignment: Alignment.center,
//                           decoration: BoxDecoration(color: kSecondaryBlue.withOpacity(0.1), shape: BoxShape.circle),
//                           child: Text("${index + 1}", style: const TextStyle(fontWeight: FontWeight.bold, color: kSecondaryBlue)),
//                         ),
//                         const SizedBox(width: 12),
//                         Expanded(
//                           child: Text(data['instructions'][index], style: GoogleFonts.lato(fontSize: 15, height: 1.5)),
//                         ),
//                       ],
//                     ),
//                   );
//                 },
//               ),
//             ],
//           ),
//         ),
//
//         const SizedBox(height: 20),
//
//         // 4. Chef Tip
//         Container(
//           width: double.infinity,
//           padding: const EdgeInsets.all(16),
//           decoration: BoxDecoration(
//             color: Colors.orange.withOpacity(0.1),
//             borderRadius: BorderRadius.circular(16),
//             border: Border.all(color: Colors.orange.withOpacity(0.3)),
//           ),
//           child: Column(
//             children: [
//               const Text("👨‍🍳 Chef's Secret", style: TextStyle(fontWeight: FontWeight.bold, color: Colors.deepOrange)),
//               const SizedBox(height: 5),
//               Text(
//                 data['chef_tip'] ?? "Enjoy your meal!",
//                 textAlign: TextAlign.center,
//                 style: const TextStyle(fontStyle: FontStyle.italic, color: Colors.brown ,),
//               ),
//             ],
//           ),
//         ),
//
//         const SizedBox(height: 30),
//
//         // Reset Button
//         OutlinedButton(
//           onPressed: () {
//             setState(() {
//               _recipeData = null;
//               _ingredientsController.clear();
//             });
//           },
//           style: OutlinedButton.styleFrom(
//             backgroundColor: kSecondaryBlue,
//             side: const BorderSide(color: kSecondaryBlue),
//             shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
//             padding: const EdgeInsets.symmetric(vertical: 20 , horizontal: 20),
//           ),
//           child: Text(" Create Another Recipe ", style: GoogleFonts.poppins(fontWeight: FontWeight.bold, color:kPrimaryYellow)),
//         ),
//         const SizedBox(height: 50),
//       ],
//     );
//   }
//
//   Widget _metaChip(IconData icon, String label, {bool isRed = false}) {
//     return Container(
//       padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
//       decoration: BoxDecoration(
//         color: isRed ? Colors.red.withOpacity(0.1) : kSecondaryBlue.withOpacity(0.05),
//         borderRadius: BorderRadius.circular(20),
//       ),
//       child: Row(
//         children: [
//           Icon(icon, size: 16, color: isRed ? Colors.red : kSecondaryBlue),
//           const SizedBox(width: 6),
//           Text(label, style: TextStyle(fontWeight: FontWeight.bold, color: isRed ? Colors.red : kSecondaryBlue)),
//         ],
//       ),
//     );
//   }
// }
/////////////////////////////////////////////////////////////////////////////
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:cloud_firestore/cloud_firestore.dart'; // Import Firestore
import 'package:firebase_auth/firebase_auth.dart';    // Import Auth
import '../../../../services/openrouter_service.dart';
import '../../../Home page/data/home_page_model.dart' show Product;

const kPrimaryYellow = Color(0xFFffff99);
const kSecondaryBlue = Color(0xff1d2763);

class SmartChefScreen extends StatefulWidget {
  const SmartChefScreen({super.key});

  @override
  State<SmartChefScreen> createState() => _SmartChefScreenState();
}

class _SmartChefScreenState extends State<SmartChefScreen> {
  final TextEditingController _ingredientsController = TextEditingController();
  final OpenRouterService _aiService = OpenRouterService();

  Map<String, dynamic>? _recipeData;
  bool _isLoading = false;
  String? _errorMessage;

  void _generateRecipe() async {
    if (_ingredientsController.text.trim().isEmpty) return;

    setState(() {
      _isLoading = true;
      _recipeData = null;
      _errorMessage = null;
    });

    FocusScope.of(context).unfocus();

    try {
      final data = await _aiService.generateRecipe(_ingredientsController.text);
      setState(() {
        _recipeData = data;
      });
    } catch (e) {
      setState(() {
        _errorMessage = e.toString();
      });
    } finally {
      setState(() {
        _isLoading = false;
      });
    }
  }

  // --- NEW: SMART ADD TO CART LOGIC ---
  Future<void> _findAndAddToCart(String ingredientName) async {
    final user = FirebaseAuth.instance.currentUser;
    if (user == null) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text("Please login to shop")));
      return;
    }

    // 1. Search Logic: We fetch products and look for a name match
    // Note: In a real app with 10,000 items, use Algolia or TypeSense.
    // For Firestore simple apps, we fetch the 'products' collection.

    try {
      // Show small feedback
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(
        content: Text("Searching store for '$ingredientName'..."),
        duration: const Duration(seconds: 1),
      ));

      final snapshot = await FirebaseFirestore.instance.collection('products').get();

      // Simple "Contains" search
      // Example: If ingredient is "Cheese", it will match "Cheddar Cheese"
      final matchingDocs = snapshot.docs.where((doc) {
        final data = doc.data();
        final productName = (data['name'] ?? '').toString().toLowerCase();
        return productName.contains(ingredientName.toLowerCase());
      }).toList();

      if (matchingDocs.isEmpty) {
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(
          content: Text("Sorry, we don't have '$ingredientName' in stock."),
          backgroundColor: Colors.orange,
        ));
        return;
      }

      // 2. If found, take the first match
      final productData = matchingDocs.first.data();
      final product = Product.fromMap(productData);

      // 3. Add to Firebase Cart (Same logic as ProductDetailsPage)
      final cartRef = FirebaseFirestore.instance
          .collection('users')
          .doc(user.uid)
          .collection('cart')
          .doc(product.id);

      final cartSnapshot = await cartRef.get();

      if (cartSnapshot.exists) {
        await cartRef.update({'quantity': FieldValue.increment(1)});
      } else {
        await cartRef.set({
          'id': product.id,
          'name': product.name,
          'price': product.price,
          'imageUrl': product.imageUrl,
          'unit': product.unit,
          'quantity': 1,
          'addedAt': FieldValue.serverTimestamp(),
        });
      }

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(
          content: Text("Added ${product.name} to your basket!"),
          backgroundColor: Colors.green,
        ));
      }

    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Error adding item: $e")));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kPrimaryYellow,
      appBar: AppBar(
        title: Text("AI Smart Chef 👨‍🍳", style: GoogleFonts.poppins(color: kSecondaryBlue, fontWeight: FontWeight.bold)),
        centerTitle: true,
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: kSecondaryBlue),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            if (_recipeData == null) ...[
              _buildInputCard(),
            ],

            const SizedBox(height: 20),

            if (_isLoading)
              const Center(child: CircularProgressIndicator(color: kSecondaryBlue)),

            if (_errorMessage != null)
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.red.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: Colors.red),
                ),
                child: Text(_errorMessage!, style: const TextStyle(color: Colors.red)),
              ),

            if (_recipeData != null)
              _buildProfessionalRecipeCard(_recipeData!),
          ],
        ),
      ),
    );
  }

  Widget _buildInputCard() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: kSecondaryBlue.withOpacity(0.1), width: 1.5),
        boxShadow: [
          BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10, offset: const Offset(0, 5))
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text("What's in your fridge?", style: GoogleFonts.poppins(fontSize: 16, fontWeight: FontWeight.w600, color: kSecondaryBlue)),
          const SizedBox(height: 10),
          TextField(
            controller: _ingredientsController,
            maxLines: 3,
            decoration: InputDecoration(
              hintText: "e.g. Chicken, Rice, Tomato...",
              hintStyle: GoogleFonts.lato(color: Colors.grey),
              filled: true,
              fillColor: Colors.grey[50],
              border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide.none),
            ),
          ),
          const SizedBox(height: 20),
          SizedBox(
            width: double.infinity,
            height: 50,
            child: ElevatedButton.icon(
              onPressed: _isLoading ? null : _generateRecipe,
              icon: const Icon(Icons.auto_awesome, color: kPrimaryYellow),
              label: Text("Generate Professional Recipe", style: GoogleFonts.poppins(fontWeight: FontWeight.bold, color: kPrimaryYellow)),
              style: ElevatedButton.styleFrom(
                backgroundColor: kSecondaryBlue,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              ),
            ),
          )
        ],
      ),
    );
  }

  Widget _buildProfessionalRecipeCard(Map<String, dynamic> data) {
    return Column(
      children: [
        // 1. Title & Meta Data
        Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(24),
            boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 15)],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                data['title'] ?? "Delicious Recipe",
                style: GoogleFonts.poppins(fontSize: 24, fontWeight: FontWeight.w800, color: kSecondaryBlue),
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  _metaChip(Icons.timer_outlined, data['prep_time'] ?? "N/A"),
                  const SizedBox(width: 10),
                  _metaChip(Icons.local_fire_department_outlined, data['calories'] ?? "N/A", isRed: true),
                ],
              )
            ],
          ),
        ),

        const SizedBox(height: 20),

        // 2. Ingredients List
        Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(24),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  const Icon(Icons.shopping_basket_outlined, color: kSecondaryBlue),
                  const SizedBox(width: 10),
                  Text("Ingredients", style: GoogleFonts.poppins(fontSize: 18, fontWeight: FontWeight.bold, color: kSecondaryBlue)),
                ],
              ),
              const Divider(),
              const SizedBox(height: 10),
              ListView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: (data['ingredients'] as List).length,
                itemBuilder: (context, index) {
                  final ing = data['ingredients'][index];
                  final isMissing = ing['is_missing'] ?? false;
                  final ingredientName = ing['item'];

                  return Padding(
                    padding: const EdgeInsets.symmetric(vertical: 8),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        // Left side: Icon + Name
                        Expanded(
                          child: Row(
                            children: [
                              Icon(
                                isMissing ? Icons.warning_amber_rounded : Icons.check_circle_outline,
                                color: isMissing ? Colors.orange : Colors.green,
                                size: 20,
                              ),
                              const SizedBox(width: 10),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                        ingredientName,
                                        style: GoogleFonts.lato(
                                            fontSize: 16,
                                            fontWeight: FontWeight.w500,
                                            color: isMissing ? Colors.orange : Colors.black87
                                        )
                                    ),
                                    Text(ing['amount'], style: GoogleFonts.lato(color: Colors.grey, fontSize: 12)),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),

                        // Right side: ADD TO CART BUTTON (Only if missing)
                        if (isMissing)
                          SizedBox(
                            height: 32,
                            child: ElevatedButton(
                              onPressed: () => _findAndAddToCart(ingredientName),
                              style: ElevatedButton.styleFrom(
                                backgroundColor: kSecondaryBlue,
                                padding: const EdgeInsets.symmetric(horizontal: 12),
                                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                              ),
                              child: const Text("Add", style: TextStyle(fontSize: 12, color: kPrimaryYellow)),
                            ),
                          )
                      ],
                    ),
                  );
                },
              ),
            ],
          ),
        ),

        const SizedBox(height: 20),

        // 3. Cooking Steps
        Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(24),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text("Instructions", style: GoogleFonts.poppins(fontSize: 18, fontWeight: FontWeight.bold, color: kSecondaryBlue)),
              const SizedBox(height: 15),
              ListView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: (data['instructions'] as List).length,
                itemBuilder: (context, index) {
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 15),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          width: 25, height: 25,
                          alignment: Alignment.center,
                          decoration: BoxDecoration(color: kSecondaryBlue.withOpacity(0.1), shape: BoxShape.circle),
                          child: Text("${index + 1}", style: const TextStyle(fontWeight: FontWeight.bold, color: kSecondaryBlue)),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Text(data['instructions'][index], style: GoogleFonts.lato(fontSize: 15, height: 1.5)),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ],
          ),
        ),

        const SizedBox(height: 20),

        // 4. Chef Tip
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.orange.withOpacity(0.1),
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: Colors.orange.withOpacity(0.3)),
          ),
          child: Column(
            children: [
              const Text("👨‍🍳 Chef's Secret", style: TextStyle(fontWeight: FontWeight.bold, color: Colors.orange)),
              const SizedBox(height: 5),
              Text(
                data['chef_tip'] ?? "Enjoy your meal!",
                textAlign: TextAlign.center,
                style: const TextStyle(fontStyle: FontStyle.italic, color: Colors.brown),
              ),
            ],
          ),
        ),

        const SizedBox(height: 30),

        OutlinedButton(
          onPressed: () {
            setState(() {
              _recipeData = null;
              _ingredientsController.clear();
            });
          },
          style: OutlinedButton.styleFrom(
            side: const BorderSide(color: kSecondaryBlue),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            padding: const EdgeInsets.symmetric(vertical: 16),
          ),
          child: Text("Create Another Recipe", style: GoogleFonts.poppins(fontWeight: FontWeight.bold, color: kSecondaryBlue)),
        ),
        const SizedBox(height: 50),
      ],
    );
  }

  Widget _metaChip(IconData icon, String label, {bool isRed = false}) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: isRed ? Colors.red.withOpacity(0.1) : kSecondaryBlue.withOpacity(0.05),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        children: [
          Icon(icon, size: 16, color: isRed ? Colors.red : kSecondaryBlue),
          const SizedBox(width: 6),
          Text(label, style: TextStyle(fontWeight: FontWeight.bold, color: isRed ? Colors.red : kSecondaryBlue)),
        ],
      ),
    );
  }
}