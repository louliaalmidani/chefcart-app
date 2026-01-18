import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:untitled10/features/Auth/presentation/pages/login/login_view.dart';
import 'package:untitled10/features/Home%20page/presentation/screens/order_history.dart';
// Ensure this path matches where your LoginBody file is located


// Import the Seeder (Adjust path if needed)
import '../../../../../../Services/database_seeder.dart';
import '../../data/home_page_model.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final user = FirebaseAuth.instance.currentUser;

    return Scaffold(
      backgroundColor: kPrimaryYellow,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: Text("My Profile", style: GoogleFonts.poppins(color: kSecondaryBlue, fontWeight: FontWeight.bold)),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            // --- 1. PROFILE HEADER (Connected to Firebase) ---
            FutureBuilder<DocumentSnapshot>(
              future: FirebaseFirestore.instance.collection('users').doc(user?.uid).get(),
              builder: (context, snapshot) {
                // Default values if loading or no data
                String displayName = "Loading...";
                String displayEmail = user?.email ?? "No Email";
                String photoUrl = "https://i.pravatar.cc/150?img=12"; // Default fallback

                if (snapshot.hasData && snapshot.data!.exists) {
                  final data = snapshot.data!.data() as Map<String, dynamic>;
                  displayName = data['name'] ?? "User";
                  // Check if photoUrl exists and is not empty
                  if (data['photoUrl'] != null && data['photoUrl'].toString().isNotEmpty) {
                    photoUrl = data['photoUrl'];
                  }
                }

                return Center(
                  child: Column(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(4),
                        decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            border: Border.all(color: kSecondaryBlue, width: 2)
                        ),
                        child: CircleAvatar(
                          radius: 50,
                          backgroundColor: Colors.white,
                          backgroundImage: NetworkImage(photoUrl),
                          onBackgroundImageError: (e, s) {
                            // Will automatically show background color if fails
                          },
                        ),
                      ),
                      const SizedBox(height: 16),
                      Text(displayName, style: GoogleFonts.poppins(fontSize: 22, fontWeight: FontWeight.bold, color: kSecondaryBlue)),
                      Text(displayEmail, style: GoogleFonts.lato(fontSize: 14, color: kSecondaryBlue.withOpacity(0.6))),
                    ],
                  ),
                );
              },
            ),

            const SizedBox(height: 40),

            // --- MENU OPTIONS ---
            _buildProfileOption(
              context,
              icon: Icons.shopping_bag_outlined,
              title: "My Orders",
              onTap: () {
                Navigator.push(context, MaterialPageRoute(builder: (context) => const OrderHistoryScreen()));
              },
            ),
            _buildProfileOption(context, icon: Icons.location_on_outlined, title: "Shipping Address", onTap: () {}),
            _buildProfileOption(context, icon: Icons.credit_card, title: "Payment Methods", onTap: () {}),
            _buildProfileOption(context, icon: Icons.settings_outlined, title: "Settings", onTap: () {}),

            const SizedBox(height: 20),

            // --- LOGOUT (Active) ---
            _buildProfileOption(
              context,
              icon: Icons.logout,
              title: "Log Out",
              isDestructive: true,
              onTap: () async {
                // 1. Sign out from Firebase
                await FirebaseAuth.instance.signOut();

                // 2. Go back to Login Screen and remove all history
                if (context.mounted) {
                  Navigator.pushAndRemoveUntil(
                      context,
                      MaterialPageRoute(builder: (_) => const LoginView()),
                          (route) => false
                  );
                }
              },
            ),

            // =======================================================
            // TEMPORARY DEVELOPER BUTTON
            // =======================================================
            const SizedBox(height: 40),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(color: Colors.red.withOpacity(0.1), border: Border.all(color: Colors.red), borderRadius: BorderRadius.circular(12)),
              child: Column(
                children: [
                  const Text("DEVELOPER ZONE", style: TextStyle(fontWeight: FontWeight.bold, color: Colors.red)),
                  const SizedBox(height: 10),
                  const Text("Click this once to fill your empty Firebase database with products.", textAlign: TextAlign.center, style: TextStyle(fontSize: 12)),
                  const SizedBox(height: 10),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton.icon(
                      onPressed: () async {
                        await DatabaseSeeder().uploadMockProducts();
                        if (context.mounted) {
                          ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text("Success! Products uploaded."), backgroundColor: Colors.green));
                        }
                      },
                      icon: const Icon(Icons.cloud_upload, color: kPrimaryYellow),
                      label: const Text("Upload Mock Data", style: TextStyle(color: kPrimaryYellow, fontWeight: FontWeight.bold)),
                      style: ElevatedButton.styleFrom(backgroundColor: kSecondaryBlue),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }

  Widget _buildProfileOption(BuildContext context, {required IconData icon, required String title, required VoidCallback onTap, bool isDestructive = false}) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.only(bottom: 16),
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: isDestructive ? Colors.redAccent : kSecondaryBlue.withOpacity(0.1), width: 1.5),
        ),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(color: isDestructive ? Colors.red.withOpacity(0.1) : kPrimaryYellow.withOpacity(0.5), shape: BoxShape.circle),
              child: Icon(icon, color: isDestructive ? Colors.red : kSecondaryBlue, size: 20),
            ),
            const SizedBox(width: 16),
            Expanded(child: Text(title, style: GoogleFonts.poppins(fontWeight: FontWeight.w600, fontSize: 16, color: isDestructive ? Colors.red : kSecondaryBlue))),
            Icon(Icons.arrow_forward_ios, size: 16, color: isDestructive ? Colors.red.withOpacity(0.5) : Colors.grey),
          ],
        ),
      ),
    );
  }
}