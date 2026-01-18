import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart' show Get;
import 'package:get/get_navigation/get_navigation.dart';
// Ensure these imports match your file structure
import 'package:untitled10/features/Auth/presentation/pages/register/register_view.dart';
import 'package:untitled10/features/Home%20page/presentation/screens/home_page_screen.dart';
import '../../../../../../services/auth_service.dart';

// --- Constants ---
const kPrimaryColor = Color(0xFF1B2A5A);
const kAccentColor = Color(0xFFF2EAD3);
const kButtonGradientStart = Color(0xFF203364);
const kButtonGradientEnd = Color(0xFF1B2A5A);

class LoginBody extends StatefulWidget {
  const LoginBody({super.key});

  @override
  State<LoginBody> createState() => _LoginBodyState();
}

class _LoginBodyState extends State<LoginBody> with SingleTickerProviderStateMixin {
  // --- Controllers ---
  late AnimationController _animationController;
  late Animation<double> _gradientPosition;
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _authService = AuthService();

  bool _showContent = false;
  bool _isLoading = false;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 10),
    )..repeat(reverse: true);

    _gradientPosition = Tween<double>(begin: -1.0, end: 2.0).animate(
        CurvedAnimation(parent: _animationController, curve: Curves.easeInOut));

    Future.delayed(const Duration(milliseconds: 200), () {
      if (mounted) setState(() => _showContent = true);
    });
  }

  @override
  void dispose() {
    _animationController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  // --- Animation Helper ---
  Widget _buildAnimatedWidget(Widget child, {required Duration delay}) {
    return AnimatedOpacity(
      opacity: _showContent ? 1.0 : 0.0,
      duration: const Duration(milliseconds: 600),
      curve: Curves.easeOut,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 600),
        curve: Curves.easeOut,
        transform: _showContent
            ? Matrix4.translationValues(0, 0, 0)
            : Matrix4.translationValues(0, 30, 0),
        child: child,
      ),
    );
  }

  // --- Login Logic ---
  void _handleLogin() async {
    if (_emailController.text.isEmpty || _passwordController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("Please fill all fields")));
      return;
    }

    setState(() => _isLoading = true);

    try {
      await _authService.signIn(
        email: _emailController.text.trim(),
        password: _passwordController.text.trim(),
      );

      if (mounted) {
        Navigator.pushAndRemoveUntil(
          context,
          MaterialPageRoute(builder: (_) => const HomePage()),
              (route) => false,
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text("Login Failed: ${e.toString()}")));
      }
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final Size size = MediaQuery.of(context).size;

    return Stack(
      children: [
        // Background
        AnimatedBuilder(
          animation: _gradientPosition,
          builder: (context, child) {
            return Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [kAccentColor, const Color(0xFFffff99)],
                  begin: Alignment(_gradientPosition.value, -1.0),
                  end: Alignment(-_gradientPosition.value, 1.0),
                ),
              ),
            );
          },
        ),

        // Content
        SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 32.0),
            child: Column(
              children: [
                SizedBox(height: size.height * 0.02),

                _buildAnimatedWidget(
                  Image.asset('assets/images/cart.png', height: 100 ),
                  delay: const Duration(milliseconds: 100),
                ),
                const SizedBox(height: 30),

                ClipRRect(
                  borderRadius: BorderRadius.circular(24.0),
                  child: BackdropFilter(
                    filter: ImageFilter.blur(sigmaX: 15.0, sigmaY: 15.0),
                    child: Container(
                      padding: const EdgeInsets.all(24.0),
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.25),
                        borderRadius: BorderRadius.circular(24.0),
                        border: Border.all(color: Colors.white.withOpacity(0.4), width: 1.5),
                      ),
                      child: Column(
                        children: [
                          _buildAnimatedWidget(
                            const Text("Welcome Back!", style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold, color: kPrimaryColor)),
                            delay: const Duration(milliseconds: 200),
                          ),
                          const SizedBox(height: 32),

                          // Email Field
                          _buildAnimatedWidget(
                            _buildInputField(
                              controller: _emailController, // Added Controller
                              icon: Icons.alternate_email_rounded,
                              label: "Email",
                              obscure: false,
                            ),
                            delay: const Duration(milliseconds: 400),
                          ),
                          const SizedBox(height: 20),

                          // Password Field
                          _buildAnimatedWidget(
                            _buildInputField(
                              controller: _passwordController, // Added Controller
                              icon: Icons.lock_outline_rounded,
                              label: "Password",
                              obscure: true,
                            ),
                            delay: const Duration(milliseconds: 500),
                          ),
                          const SizedBox(height: 20),

                          // Login Button
                          _buildAnimatedWidget(
                            _buildLoginButton(),
                            delay: const Duration(milliseconds: 700),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 28),
                _buildAnimatedWidget(_buildDivider(), delay: const Duration(milliseconds: 800)),
                const SizedBox(height: 36),

                // Sign Up Link
                _buildAnimatedWidget(
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text("Don't have an account? ", style: TextStyle(color: kPrimaryColor.withOpacity(0.8))),
                      TextButton(
                        onPressed: () => Get.to(() => const RegisterView()),
                        child: const Text("Sign Up", style: TextStyle(color: kPrimaryColor, fontWeight: FontWeight.bold)),
                      ),
                    ],
                  ),
                  delay: const Duration(milliseconds: 1000),
                ),
              ],
            ),
          ),
        ),

        // Loading Indicator
        if (_isLoading)
          Container(
            color: Colors.black45,
            child: const Center(child: CircularProgressIndicator(color: kPrimaryColor)),
          ),
      ],
    );
  }

  Widget _buildInputField({
    required TextEditingController controller, // Now accepts controller
    required IconData icon,
    required String label,
    required bool obscure,
  }) {
    return TextFormField(
      controller: controller, // Connected
      obscureText: obscure,
      style: const TextStyle(color: kPrimaryColor, fontWeight: FontWeight.w500),
      decoration: InputDecoration(
        labelText: label,
        labelStyle: TextStyle(color: kPrimaryColor.withOpacity(0.7)),
        prefixIcon: Icon(icon, color: kPrimaryColor, size: 20),
        filled: true,
        fillColor: Colors.white.withOpacity(0.6),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(14), borderSide: BorderSide.none),
      ),
    );
  }

  Widget _buildLoginButton() {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        gradient: const LinearGradient(
          colors: [kButtonGradientStart, kButtonGradientEnd],
        ),
        boxShadow: [
          BoxShadow(color: kPrimaryColor.withOpacity(0.4), blurRadius: 10, offset: const Offset(0, 5)),
        ],
      ),
      child: ElevatedButton(
        // FIXED: Calls the function directly
        onPressed: _handleLogin,
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.transparent,
          shadowColor: Colors.transparent,
          padding: const EdgeInsets.symmetric(vertical: 18),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        ),
        child: const Text(
          "Log In",
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.white),
        ),
      ),
    );
  }

  Widget _buildDivider() {
    return Row(
      children: [
        Expanded(child: Divider(color: kPrimaryColor.withOpacity(0.3))),
        Padding(padding: const EdgeInsets.symmetric(horizontal: 12.0), child: Text("or", style: TextStyle(color: kPrimaryColor.withOpacity(0.7)))),
        Expanded(child: Divider(color: kPrimaryColor.withOpacity(0.3))),
      ],
    );
  }
}