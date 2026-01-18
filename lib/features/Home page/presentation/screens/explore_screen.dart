import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../data/home_page_model.dart';

import '../widgets/home_page_widgets.dart';
import 'category_products_screen.dart';


class ExploreScreen extends StatelessWidget {
  const ExploreScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kPrimaryYellow,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: Text(
          "Find Products",
          style: GoogleFonts.poppins(
            color: kSecondaryBlue,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
        automaticallyImplyLeading: false, // Hide back button if this is a main tab
      ),
      body: Column(
        children: [
          // Search Bar
          const Padding(
            padding: EdgeInsets.all(20.0),
            child: MarketSearchBar(),
          ),

          // Grid of Categories
          Expanded(
            child: GridView.builder(
              padding: const EdgeInsets.all(20),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2, // 2 Columns
                crossAxisSpacing: 15,
                mainAxisSpacing: 15,
                childAspectRatio: 1.1, // Slightly rectangular
              ),
              itemCount: mockCategories.length,
              itemBuilder: (context, index) {
                final category = mockCategories[index];
                return _buildCategoryTile(context, category);
              },
            ),
          ),
        ],
      ),
      // We will handle BottomNav in a main wrapper later,
      // or you can copy the BottomBar from home_screen here if you want it on every page.
    );
  }

  Widget _buildCategoryTile(BuildContext context, Category category) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => CategoryProductsScreen(
          categoryId: category.id,    // Passes '1' for Fruit
          categoryName: category.name, // Passes 'Fruits'
        ),),
        );
      },
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: kSecondaryBlue.withOpacity(0.1), width: 1.5),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              category.iconEmoji,
              style: const TextStyle(fontSize: 40),
            ),
            const SizedBox(height: 12),
            Text(
              category.name,
              style: GoogleFonts.poppins(
                fontWeight: FontWeight.bold,
                color: kSecondaryBlue,
                fontSize: 16,
              ),
            ),
          ],
        ),
      ),
    );
  }
}