import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:untitled10/features/Home%20page/presentation/screens/success_screen.dart';
import '../../data/home_page_model.dart';


class CheckoutScreen extends StatefulWidget {
  final double totalAmount;
  const CheckoutScreen({Key? key, required this.totalAmount}) : super(key: key);

  @override
  State<CheckoutScreen> createState() => _CheckoutScreenState();
}

class _CheckoutScreenState extends State<CheckoutScreen> {
  // Mock Data for Logic
  int _selectedTimeSlot = 0;
  int _selectedPayment = 0; // 0 = Card, 1 = Cash

  final List<String> _timeSlots = [
    "Today, 4pm - 6pm",
    "Today, 6pm - 8pm",
    "Tomorrow, 8am - 10am",
    "Tomorrow, 10am - 12pm",
  ];

  @override
  Widget build(BuildContext context) {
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
          "Checkout",
          style: GoogleFonts.poppins(color: kSecondaryBlue, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // --- 1. DELIVERY ADDRESS ---
            _sectionTitle("Delivery Address"),
            const SizedBox(height: 10),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: kSecondaryBlue.withOpacity(0.1), width: 1.5),
              ),
              child: Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: kSecondaryBlue.withOpacity(0.05),
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(Icons.location_on, color: kSecondaryBlue),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Home",
                          style: GoogleFonts.poppins(fontWeight: FontWeight.bold, color: kSecondaryBlue),
                        ),
                        Text(
                          "123 Market Street, Apt 4B\nNew York, NY",
                          style: GoogleFonts.lato(color: Colors.grey[600], height: 1.4),
                        ),
                      ],
                    ),
                  ),
                  IconButton(
                    onPressed: () {},
                    icon: const Icon(Icons.edit_outlined, color: kSecondaryBlue, size: 20),
                  )
                ],
              ),
            ),

            const SizedBox(height: 30),

            // --- 2. TIME SLOT (Crucial for Grocery) ---
            _sectionTitle("Delivery Time"),
            const SizedBox(height: 10),
            Wrap(
              spacing: 10,
              runSpacing: 10,
              children: List.generate(_timeSlots.length, (index) {
                final isSelected = _selectedTimeSlot == index;
                return GestureDetector(
                  onTap: () => setState(() => _selectedTimeSlot = index),
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                    decoration: BoxDecoration(
                      color: isSelected ? kSecondaryBlue : Colors.white,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(
                        color: isSelected ? kSecondaryBlue : kSecondaryBlue.withOpacity(0.2),
                        width: 1.5,
                      ),
                    ),
                    child: Text(
                      _timeSlots[index],
                      style: GoogleFonts.lato(
                        fontWeight: FontWeight.bold,
                        color: isSelected ? kPrimaryYellow : kSecondaryBlue,
                      ),
                    ),
                  ),
                );
              }),
            ),

            const SizedBox(height: 30),

            // --- 3. PAYMENT METHOD ---
            _sectionTitle("Payment Method"),
            const SizedBox(height: 10),
            Row(
              children: [
                _paymentOption(0, "Credit Card", Icons.credit_card),
                const SizedBox(width: 16),
                _paymentOption(1, "Cash on Delivery", Icons.money),
              ],
            ),

            const SizedBox(height: 30),

            // --- 4. ORDER SUMMARY ---
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.5),
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: kSecondaryBlue.withOpacity(0.1)),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text("Total Amount", style: GoogleFonts.lato(color: kSecondaryBlue)),
                  Text(
                    "\$${widget.totalAmount.toStringAsFixed(2)}",
                    style: GoogleFonts.poppins(
                      fontSize: 22,
                      fontWeight: FontWeight.w800,
                      color: kSecondaryBlue,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: SizedBox(
            height: 60,
            child: ElevatedButton(
              onPressed: () {
                // Navigate to Success
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (context) => const OrderSuccessScreen()),
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: kSecondaryBlue,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
              ),
              child: Text(
                "Place Order",
                style: GoogleFonts.poppins(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: kPrimaryYellow,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _sectionTitle(String title) {
    return Text(
      title,
      style: GoogleFonts.poppins(
        fontSize: 18,
        fontWeight: FontWeight.bold,
        color: kSecondaryBlue,
      ),
    );
  }

  Widget _paymentOption(int index, String label, IconData icon) {
    final isSelected = _selectedPayment == index;
    return Expanded(
      child: GestureDetector(
        onTap: () => setState(() => _selectedPayment = index),
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 20),
          decoration: BoxDecoration(
            color: isSelected ? kSecondaryBlue : Colors.white,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(
              color: isSelected ? kSecondaryBlue : kSecondaryBlue.withOpacity(0.2),
              width: 1.5,
            ),
          ),
          child: Column(
            children: [
              Icon(icon, color: isSelected ? kPrimaryYellow : kSecondaryBlue, size: 28),
              const SizedBox(height: 8),
              Text(
                label,
                style: GoogleFonts.lato(
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                  color: isSelected ? kPrimaryYellow : kSecondaryBlue,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}