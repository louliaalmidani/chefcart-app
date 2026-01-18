import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:untitled10/features/Home%20page/presentation/screens/home_page_screen.dart';
import '../../data/home_page_model.dart';


class OrderSuccessScreen extends StatefulWidget {
  const OrderSuccessScreen({Key? key}) : super(key: key);

  @override
  State<OrderSuccessScreen> createState() => _OrderSuccessScreenState();
}

class _OrderSuccessScreenState extends State<OrderSuccessScreen> with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(vsync: this, duration: const Duration(milliseconds: 800));
    _scaleAnimation = CurvedAnimation(parent: _controller, curve: Curves.elasticOut);
    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kPrimaryYellow,
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(30.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Animated Checkmark Circle
              ScaleTransition(
                scale: _scaleAnimation,
                child: Container(
                  height: 150,
                  width: 150,
                  decoration: BoxDecoration(
                    color: kSecondaryBlue,
                    shape: BoxShape.circle,
                    boxShadow: [
                      BoxShadow(
                        color: kSecondaryBlue.withOpacity(0.3),
                        blurRadius: 30,
                        offset: const Offset(0, 15),
                      )
                    ],
                  ),
                  child: const Icon(Icons.check, size: 80, color: kPrimaryYellow),
                ),
              ),
              const SizedBox(height: 40),

              Text(
                "Order Placed!",
                style: GoogleFonts.poppins(
                  fontSize: 32,
                  fontWeight: FontWeight.w800,
                  color: kSecondaryBlue,
                ),
              ),
              const SizedBox(height: 16),
              Text(
                "Your groceries are being packed with care.\nDelivery scheduled for Today, 4pm - 6pm.",
                textAlign: TextAlign.center,
                style: GoogleFonts.lato(
                  fontSize: 16,
                  color: kSecondaryBlue.withOpacity(0.7),
                  height: 1.5,
                ),
              ),

              const SizedBox(height: 60),

              // Track Order Button
              SizedBox(
                width: double.infinity,
                height: 55,
                child: OutlinedButton(
                  onPressed: () {
                    // Navigate to Orders/Profile (Future Step)
                  },
                  style: OutlinedButton.styleFrom(
                    side: const BorderSide(color: kSecondaryBlue, width: 2),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                  ),
                  child: Text(
                    "Track Order",
                    style: GoogleFonts.poppins(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: kSecondaryBlue,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 16),

              // Back Home Button
              SizedBox(
                width: double.infinity,
                height: 55,
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.pushAndRemoveUntil(
                      context,
                      MaterialPageRoute(builder: (context) => const HomePage()),
                          (route) => false, // Remove all previous screens from stack
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: kSecondaryBlue,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                  ),
                  child: Text(
                    "Continue Shopping",
                    style: GoogleFonts.poppins(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: kPrimaryYellow,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}