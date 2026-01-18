import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:untitled10/features/Auth/presentation/pages/complete_information/complete_information_view.dart';
import '../../../../../../services/auth_service.dart';
import '../../complete_information/widgets/complete_Information_body.dart';

// --- Constants ---
const kPrimaryColor = Color(0xFF1B2A5A);
const kAccentColor = Color(0xFFF2EAD3);
const kButtonGradientStart = Color(0xFF203364);
const kButtonGradientEnd = Color(0xFF1B2A5A);

class RegisterBody extends StatefulWidget {
  const RegisterBody({super.key});

  @override
  State<RegisterBody> createState() => _RegisterBodyState();
}

class _RegisterBodyState extends State<RegisterBody> with TickerProviderStateMixin {
  late AnimationController _backgroundAnimationController;
  late AnimationController _contentAnimationController;
  late Animation<double> _gradientPosition;

  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController(); // 👈 Added for validation
  final _authService = AuthService();
  bool _isLoading = false;

  @override
  void initState() {
    super.initState();

    _backgroundAnimationController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 10),
    )..repeat(reverse: true);

    _gradientPosition = Tween<double>(begin: -1.0, end: 2.0).animate(
      CurvedAnimation(parent: _backgroundAnimationController, curve: Curves.easeInOut),
    );

    _contentAnimationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2000),
    )..forward();
  }

  @override
  void dispose() {
    _backgroundAnimationController.dispose();
    _contentAnimationController.dispose();
    _nameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  Widget _buildAnimatedWidget(Widget child, {required double intervalStart}) {
    final intervalEnd = intervalStart + 0.4 > 1.0 ? 1.0 : intervalStart + 0.4;
    return AnimatedBuilder(
      animation: _contentAnimationController,
      child: child,
      builder: (context, child) {
        final animation = CurvedAnimation(
          parent: _contentAnimationController,
          curve: Interval(intervalStart, intervalEnd, curve: Curves.easeOut),
        );
        return FadeTransition(
          opacity: animation,
          child: Transform.translate(
            offset: Offset(0.0, 50 * (1.0 - animation.value)),
            child: child,
          ),
        );
      },
    );
  }

  // ✅ Extracted sign-up logic for clarity
  Future<void> _signUp() async {
    print('🚀 _signUp() STARTED');
    setState(() => _isLoading = true);

    try {
      print('🔐 Creating auth user...');
      await _authService.signUp(
        email: _emailController.text.trim(),
        password: _passwordController.text.trim(),
        name: _nameController.text.trim(),
      );
      print('✅ Auth success!');

      // Even if Firestore failed silently, we still want to proceed
      if (mounted) {
        print('➡️ Navigating to CompleteInformationView...');
        await Navigator.of(context, rootNavigator: true).pushAndRemoveUntil(
          MaterialPageRoute(builder: (context) => const CompleteInformationView()),
              (route) => false,
        );
        print('✅ Navigation completed!');
      }
    } catch (e, st) {
      print('❌ SIGN-UP FAILED: $e');
      print('StackTrace: $st');
      _showError('Sign-up failed: ${e.toString()}');
    } finally {
      print('🔚 _signUp() FINISHED (resetting loading)');
      if (mounted) {
        setState(() => _isLoading = false);
      }
    }
  }
  // Future<void> _signUp() async {
  //   // Trim inputs
  //   final name = _nameController.text.trim();
  //   final email = _emailController.text.trim();
  //   final password = _passwordController.text.trim();
  //   final confirmPassword = _confirmPasswordController.text.trim();
  //
  //   // Validation
  //   if (name.isEmpty || email.isEmpty || password.isEmpty || confirmPassword.isEmpty) {
  //     _showError("Please fill all fields.");
  //     return;
  //   }
  //
  //   if (password != confirmPassword) {
  //     _showError("Passwords do not match.");
  //     return;
  //   }
  //
  //   if (password.length < 6) {
  //     _showError("Password must be at least 6 characters.");
  //     return;
  //   }
  //
  //   setState(() => _isLoading = true);
  //
  //   try {
  //     await _authService.signUp(
  //       email: email,
  //       password: password,
  //       name: name,
  //     );
  //
  //     if (mounted) {
  //       try {
  //         await Navigator.of(context, rootNavigator: true).pushAndRemoveUntil(
  //           MaterialPageRoute(builder: (context) => CompleteInformationView()),
  //               (route) => false,
  //         );
  //         print('✅ Navigation succeeded');
  //       } catch (e, st) {
  //         print('❌ Navigation failed: $e');
  //         print('StackTrace: $st');
  //         _showError('Failed to navigate. Please restart the app.');
  //       }
  //     }
  //   } catch (e) {
  //     _showError(e.toString());
  //   } finally {
  //     if (mounted) setState(() => _isLoading = false);
  //   }
  // }

  void _showError(String message) {
    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(message),
          backgroundColor: Colors.red,
          duration: const Duration(seconds: 3),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final Size size = MediaQuery.of(context).size;

    return Scaffold(
      resizeToAvoidBottomInset: false,
      backgroundColor: Colors.transparent,
      body: Stack(
        children: [
          // Animated Background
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

          // Scrollable Content
          SafeArea(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 32.0),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  SizedBox(height: size.height * 0.02),

                  // Glassmorphic Form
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
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            // Title
                            _buildAnimatedWidget(
                              const Text(
                                "Create Account",
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  fontSize: 32,
                                  fontWeight: FontWeight.bold,
                                  color: kPrimaryColor,
                                  letterSpacing: 0.5,
                                ),
                              ),
                              intervalStart: 0.0,
                            ),
                            const SizedBox(height: 8),
                            _buildAnimatedWidget(
                              Text(
                                "Let's get you started!",
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  fontSize: 16,
                                  color: kPrimaryColor.withOpacity(0.7),
                                ),
                              ),
                              intervalStart: 0.1,
                            ),
                            const SizedBox(height: 32),

                            // Name Field ✅ with controller
                            _buildAnimatedWidget(
                              _buildInputField(
                                icon: Icons.person_outline_rounded,
                                label: "Full Name",
                                obscure: false,
                                controller: _nameController,
                              ),
                              intervalStart: 0.2,
                            ),
                            const SizedBox(height: 20),

                            // Email Field ✅ with controller
                            _buildAnimatedWidget(
                              _buildInputField(
                                icon: Icons.alternate_email_rounded,
                                label: "Email",
                                obscure: false,
                                controller: _emailController,
                              ),
                              intervalStart: 0.3,
                            ),
                            const SizedBox(height: 20),

                            // Password Field ✅ with controller
                            _buildAnimatedWidget(
                              _buildInputField(
                                icon: Icons.lock_outline_rounded,
                                label: "Password",
                                obscure: true,
                                controller: _passwordController,
                              ),
                              intervalStart: 0.4,
                            ),
                            const SizedBox(height: 20),

                            // Confirm Password Field ✅ with controller
                            _buildAnimatedWidget(
                              _buildInputField(
                                icon: Icons.lock_person_rounded,
                                label: "Confirm Password",
                                obscure: true,
                                controller: _confirmPasswordController,
                              ),
                              intervalStart: 0.5,
                            ),
                            const SizedBox(height: 24),

                            // Register Button
                            _buildAnimatedWidget(
                              _buildRegisterButton(),
                              intervalStart: 0.6,
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: 28),

                  // Sign In Prompt
                  _buildAnimatedWidget(
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          "Already have an account? ",
                          style: TextStyle(color: kPrimaryColor.withOpacity(0.8)),
                        ),
                        TextButton(
                          onPressed: () {
                            Navigator.of(context).pop();
                          },
                          child: const Text(
                            "Log In",
                            style: TextStyle(
                              color: kPrimaryColor,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ],
                    ),
                    intervalStart: 0.7,
                  ),
                  SizedBox(height: size.height * 0.05),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ✅ Updated: now takes controller
  Widget _buildInputField({
    required IconData icon,
    required String label,
    required bool obscure,
    required TextEditingController controller,
  }) {
    return TextFormField(
      controller: controller,
      obscureText: obscure,
      style: const TextStyle(color: kPrimaryColor, fontWeight: FontWeight.w500),
      decoration: InputDecoration(
        labelText: label,
        labelStyle: TextStyle(color: kPrimaryColor.withOpacity(0.7)),
        prefixIcon: Icon(icon, color: kPrimaryColor, size: 20),
        filled: true,
        fillColor: Colors.white.withOpacity(0.6),
        contentPadding: const EdgeInsets.symmetric(vertical: 16, horizontal: 16),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide.none,
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide(color: Colors.white.withOpacity(0.8)),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: kPrimaryColor, width: 1.5),
        ),
      ),
    );
  }

  Widget _buildRegisterButton() {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        gradient: const LinearGradient(
          colors: [kButtonGradientStart, kButtonGradientEnd],
          begin: Alignment.centerLeft,
          end: Alignment.centerRight,
        ),
        boxShadow: [
          BoxShadow(
            color: kPrimaryColor.withOpacity(0.4),
            blurRadius: 10,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: ElevatedButton(
        onPressed: _isLoading ? null : _signUp, // ✅ Direct call, disabled when loading
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.transparent,
          shadowColor: Colors.transparent,
          padding: const EdgeInsets.symmetric(vertical: 18),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
        ),
        child: _isLoading
            ? const CircularProgressIndicator(
          valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
          strokeWidth: 2,
        )
            : const Text(
          "Register",
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
      ),
    );
  }
}