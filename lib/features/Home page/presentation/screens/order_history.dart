import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../../data/home_page_model.dart';

class OrderHistoryScreen extends StatelessWidget {
  const OrderHistoryScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final userId = FirebaseAuth.instance.currentUser?.uid;

    if (userId == null) return const Scaffold(body: Center(child: Text("Log in to view orders")));

    return Scaffold(
      backgroundColor: kPrimaryYellow,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: kSecondaryBlue),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          "My Orders",
          style: GoogleFonts.poppins(color: kSecondaryBlue, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
      ),
      body: StreamBuilder<QuerySnapshot>(
        stream: FirebaseFirestore.instance
            .collection('users')
            .doc(userId)
            .collection('orders')
            .orderBy('date', descending: true) // Show newest first
            .snapshots(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
            return Center(
              child: Text(
                "No past orders",
                style: GoogleFonts.poppins(color: kSecondaryBlue),
              ),
            );
          }

          final orders = snapshot.data!.docs;

          return ListView.builder(
            padding: const EdgeInsets.all(20),
            itemCount: orders.length,
            itemBuilder: (context, index) {
              final data = orders[index].data() as Map<String, dynamic>;
              // Parse date safely
              DateTime date = DateTime.now();
              if (data['date'] != null) {
                date = (data['date'] as Timestamp).toDate();
              }

              return Container(
                margin: const EdgeInsets.only(bottom: 20),
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: kSecondaryBlue.withOpacity(0.1), width: 1.5),
                ),
                child: Column(
                  children: [
                    // Header: ID and Status
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          "#${orders[index].id.substring(0, 6).toUpperCase()}",
                          style: GoogleFonts.poppins(fontWeight: FontWeight.bold, color: kSecondaryBlue, fontSize: 16),
                        ),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                          decoration: BoxDecoration(
                            color: data['status'] == "Delivered" ? kPrimaryYellow : kSecondaryBlue,
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: Text(
                            data['status'] ?? 'Processing',
                            style: GoogleFonts.lato(
                              fontSize: 12,
                              fontWeight: FontWeight.bold,
                              color: data['status'] == "Delivered" ? kSecondaryBlue : kPrimaryYellow,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    const Divider(),
                    const SizedBox(height: 12),

                    // Details
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text("${data['itemsCount'] ?? 0} Items", style: GoogleFonts.lato(color: Colors.grey[600])),
                        Text(
                          "\$${(data['totalAmount'] ?? 0).toStringAsFixed(2)}",
                          style: GoogleFonts.poppins(fontWeight: FontWeight.bold, fontSize: 18, color: kSecondaryBlue),
                        ),
                      ],
                    ),
                    const SizedBox(height: 6),
                    Row(
                      children: [
                        Icon(Icons.calendar_today, size: 14, color: Colors.grey[400]),
                        const SizedBox(width: 6),
                        Text("${date.day}/${date.month}/${date.year}", style: GoogleFonts.lato(color: Colors.grey[400], fontSize: 12)),
                      ],
                    ),
                  ],
                ),
              );
            },
          );
        },
      ),
    );
  }
}