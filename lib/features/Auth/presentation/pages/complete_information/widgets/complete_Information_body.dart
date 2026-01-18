import 'dart:ui';
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:untitled10/features/Home%20page/presentation/screens/home_page_screen.dart';
import '../../../../../../services/auth_service.dart'; // Adjust path if needed

const kPrimaryColor = Color(0xFF1B2A5A);
const kAccentColor = Color(0xFFF2EAD3);
const kButtonGradientStart = Color(0xFF203364);
const kButtonGradientEnd = Color(0xFF1B2A5A);

enum UiState { infoEntry, otpVerification }

class CompleteInformationBody extends StatefulWidget {
  const CompleteInformationBody({super.key});

  @override
  State<CompleteInformationBody> createState() => _CompleteInformationBodyState();
}

class _CompleteInformationBodyState extends State<CompleteInformationBody> with TickerProviderStateMixin {
  UiState _currentState = UiState.infoEntry;
  String _selectedCountryCode = '+1';

  late AnimationController _backgroundController;
  late Animation<double> _gradientPosition;

  final _addressController = TextEditingController();
  final _phoneController = TextEditingController();
  final AuthService _authService = AuthService();

  // --- AVATAR SELECTION ---
  int _selectedAvatarIndex = 0;
  final List<String> _avatars = [
    "https://static.vecteezy.com/system/resources/previews/004/773/704/original/a-girl-s-face-with-a-beautiful-smile-a-female-avatar-for-a-website-and-social-network-vector.jpg",
    "https://static.vecteezy.com/system/resources/previews/024/183/525/original/avatar-of-a-man-portrait-of-a-young-guy-illustration-of-male-character-in-modern-color-style-vector.jpg",
    // "https://i.pravatar.cc/150?img=12", // The guy with glasses
    // "https://i.pravatar.cc/150?img=5",  // Woman with hat
    // "https://i.pravatar.cc/150?img=3",  // Man in suit
    // "https://i.pravatar.cc/150?img=9",  // Woman smiling
    // "https://i.pravatar.cc/150?img=11", // Man with beard
    // "https://i.pravatar.cc/150?img=24", // Young woman
  ];

  @override
  void initState() {
    super.initState();
    _backgroundController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 10),
    )..repeat(reverse: true);

    _gradientPosition = Tween<double>(begin: -1.0, end: 2.0).animate(
        CurvedAnimation(parent: _backgroundController, curve: Curves.easeInOut));
  }

  @override
  void dispose() {
    _backgroundController.dispose();
    _addressController.dispose();
    _phoneController.dispose();
    super.dispose();
  }

  void _requestOtp() {
    setState(() {
      _currentState = UiState.otpVerification;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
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
        SafeArea(
          child: Center(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 32.0),
              child: _buildGlassmorphicCard(),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildGlassmorphicCard() {
    return ClipRRect(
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
              const Text("Almost There!", textAlign: TextAlign.center, style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold, color: kPrimaryColor)),
              const SizedBox(height: 8),
              Text(
                _currentState == UiState.infoEntry ? "Pick an avatar & details." : "Enter the code sent to your phone.",
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 16, color: kPrimaryColor.withOpacity(0.7)),
              ),
              const SizedBox(height: 24),

              // --- NEW: AVATAR SELECTOR ---
              if (_currentState == UiState.infoEntry) ...[
                const Text("Choose your gender by avatar :", style: TextStyle(fontWeight: FontWeight.bold, color: kPrimaryColor)),
                const SizedBox(height: 10),
                SizedBox(
                  height: 80,
                  child: ListView.builder(
                    scrollDirection: Axis.horizontal,
                    itemCount: _avatars.length,
                    itemBuilder: (context, index) {
                      final isSelected = _selectedAvatarIndex == index;
                      return GestureDetector(
                        onTap: () => setState(() => _selectedAvatarIndex = index),
                        child: AnimatedContainer(
                          duration: const Duration(milliseconds: 300),
                          margin: const EdgeInsets.only(right: 12),
                          padding: const EdgeInsets.all(2),
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            border: Border.all(
                                color: isSelected ? kPrimaryColor : Colors.transparent,
                                width: 3
                            ),
                            boxShadow: isSelected ? [BoxShadow(color: kPrimaryColor.withOpacity(0.3), blurRadius: 8)] : [],
                          ),
                          child: CircleAvatar(
                            radius: 30,
                            backgroundImage: NetworkImage(_avatars[index]),
                          ),
                        ),
                      );
                    },
                  ),
                ),
                const SizedBox(height: 24),
              ],

              // Address Field
              _buildInputField(
                controller: _addressController,
                icon: Icons.home_outlined,
                label: "Address",
                enabled: _currentState == UiState.infoEntry,
              ),
              const SizedBox(height: 20),

              // Phone Field
              _buildPhoneField(),
              const SizedBox(height: 32),

              AnimatedSwitcher(
                duration: const Duration(milliseconds: 400),
                child: _currentState == UiState.otpVerification
                    ? _buildOtpSection()
                    : _buildActionButton(title: "Send Code", onPressed: _requestOtp),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildPhoneField() {
    return TextFormField(
      controller: _phoneController,
      enabled: _currentState == UiState.infoEntry,
      keyboardType: TextInputType.phone,
      style: const TextStyle(color: kPrimaryColor, fontWeight: FontWeight.w500),
      decoration: InputDecoration(
        labelText: "Phone Number",
        labelStyle: TextStyle(color: kPrimaryColor.withOpacity(0.7)),
        prefixIcon: _buildCountryCodePicker(),
        filled: true,
        fillColor: Colors.white.withOpacity(0.6),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(14), borderSide: BorderSide.none),
      ),
    );
  }

  Widget _buildCountryCodePicker() {
    return Padding(
      padding: const EdgeInsets.only(left: 12.0, right: 8.0),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<String>(
          value: _selectedCountryCode,
          onChanged: _currentState == UiState.infoEntry
              ? (v) => setState(() => _selectedCountryCode = v!)
              : null,
          items: ['+1', '+44', '+91', '+61'].map((v) => DropdownMenuItem(value: v, child: Text(v, style: const TextStyle(color: kPrimaryColor, fontWeight: FontWeight.w600)))).toList(),
        ),
      ),
    );
  }

  Widget _buildInputField({
    required TextEditingController controller,
    required IconData icon,
    required String label,
    bool enabled = true,
  }) {
    return TextFormField(
      controller: controller,
      enabled: enabled,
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

  Widget _buildOtpSection() {
    return Column(
      key: const ValueKey('otp'),
      children: [
        Text("Enter 6-digit code", style: TextStyle(color: kPrimaryColor.withOpacity(0.8), fontSize: 16)),
        const SizedBox(height: 16),
        _buildOtpInput(),
        const SizedBox(height: 24),
        _buildActionButton(
          title: "Verify & Finish",
          onPressed: () async {
            if (_addressController.text.isEmpty || _phoneController.text.isEmpty) {
              ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text("Please fill all details")));
              return;
            }
            try {
              // --- UPDATED: Passing the selected avatar URL ---
              await _authService.updateAdditionalProfile(
                address: _addressController.text.trim(),
                phoneNumber: "${_selectedCountryCode}${_phoneController.text.trim()}",
                photoUrl: _avatars[_selectedAvatarIndex], // Sending the chosen photo
              );

              if (mounted) {
                Navigator.pushAndRemoveUntil(
                  context,
                  MaterialPageRoute(builder: (context) => const HomePage()),
                      (route) => false,
                );
              }
            } catch (e) {
              ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Error: $e")));
            }
          },
        ),
      ],
    );
  }

  Widget _buildOtpInput() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: List.generate(6, (index) => SizedBox(
        width: 45, height: 55,
        child: TextFormField(
          textAlign: TextAlign.center,
          style: GoogleFonts.lato(fontSize: 22, fontWeight: FontWeight.bold, color: kPrimaryColor),
          keyboardType: TextInputType.number,
          inputFormatters: [LengthLimitingTextInputFormatter(1), FilteringTextInputFormatter.digitsOnly],
          decoration: InputDecoration(filled: true, fillColor: Colors.white.withOpacity(0.8), border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide.none)),
          onChanged: (val) {
            if (val.length == 1 && index < 5) FocusScope.of(context).nextFocus();
            if (val.isEmpty && index > 0) FocusScope.of(context).previousFocus();
          },
        ),
      )),
    );
  }

  Widget _buildActionButton({required String title, required VoidCallback onPressed}) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        gradient: const LinearGradient(colors: [kButtonGradientStart, kButtonGradientEnd]),
        boxShadow: [BoxShadow(color: kPrimaryColor.withOpacity(0.4), blurRadius: 10, offset: const Offset(0, 5))],
      ),
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
            backgroundColor: Colors.transparent, shadowColor: Colors.transparent, padding: const EdgeInsets.symmetric(vertical: 18)),
        child: Text(title, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.white)),
      ),
    );
  }
}