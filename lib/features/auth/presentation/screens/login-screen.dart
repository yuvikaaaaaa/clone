import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:jalkrishi_ai/core/theme/image.dart';
import 'package:jalkrishi_ai/features/home/presentation/screens/home_page_screen.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';

class AuthScreen extends StatelessWidget {
  const AuthScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.neutral,
      body: Stack(
        children: [
          /// 🌈 Background Glow
          // Positioned(
          //   top: -100,
          //   right: -100,
          //   child: _blurCircle(AppColors.primary.withOpacity(0.2)),
          // ),
          // Positioned(
          //   bottom: -100,
          //   left: -100,
          //   child: _blurCircle(Colors.blue.withOpacity(0.2)),
          // ),

          /// Main Content
          SafeArea(
            child: Center(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(20),
                child: Column(
                  children: [
                    /// 🌿 Logo + Title
                    _buildHeader(),

                    const SizedBox(height: 30),

                    /// 🔐 Card
                    _buildLoginCard(context),

                    const SizedBox(height: 20),
                    _buildHorizontalImageList(),
                    const SizedBox(height: 20),
                    Text(
                      "© 2024 JalKrishi AI Technologies",
                      style: AppTextStyles.label.copyWith(
                        color: AppColors.grey,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ================= HEADER =================

  Widget _buildHeader() {
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(24),
            boxShadow: [
              BoxShadow(blurRadius: 30, color: Colors.black.withOpacity(0.05)),
            ],
          ),
          child: const Icon(Icons.eco, color: AppColors.primary, size: 40),
        ),
        const SizedBox(height: 16),
        const Text(
          "JalKrishi AI",
          style: TextStyle(
            fontSize: 32,
            fontWeight: FontWeight.bold,
            color: AppColors.primaryDark,
          ),
        ),
        const SizedBox(height: 6),
        const Text(
          "Precision agriculture for a sustainable future.",
          textAlign: TextAlign.center,
        ),
      ],
    );
  }

  // ================= CARD =================

  Widget _buildLoginCard(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(28),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
        child: Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(0.85),
            borderRadius: BorderRadius.circular(28),
            boxShadow: [
              BoxShadow(blurRadius: 40, color: Colors.black.withOpacity(0.05)),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              /// Title
              const Text(
                "Welcome Back",
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 6),
              const Text(
                "Enter your mobile number to receive a verification code.",
                style: TextStyle(fontSize: 13),
              ),

              const SizedBox(height: 24),

              /// Phone Input
              const Text(
                "MOBILE NUMBER",
                style: TextStyle(
                  fontSize: 10,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 1,
                ),
              ),
              const SizedBox(height: 8),

              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(16),
                  color: AppColors.labelBackground,
                ),

                child: Row(
                  children: [
                    const Text("+91"),
                    const SizedBox(width: 10),
                    Expanded(
                      child: TextField(
                        keyboardType: TextInputType.phone, // only 10 digits
                        inputFormatters: [
                          FilteringTextInputFormatter.digitsOnly,
                          LengthLimitingTextInputFormatter(10),
                        ],

                        style: AppTextStyles.bodyLarge,
                        cursorColor: AppColors.primaryDark,
                        decoration: const InputDecoration(
                          border: InputBorder.none,
                          fillColor: AppColors.background,
                          hintText: "9670064455",
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 24),

              /// Get OTP Button
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.primaryDark,
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                    elevation: 0,
                  ),
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const HomePageScreen(),
                      ),
                    );
                  },
                  child: const Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text("Get OTP"),
                      SizedBox(width: 8),
                      Icon(Icons.arrow_forward),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 20),

              /// Divider
              Row(
                children: [
                  Expanded(child: Divider(color: AppColors.grey)),
                  const Padding(
                    padding: EdgeInsets.symmetric(horizontal: 8),
                    child: Text(
                      "OR SIGN UP",
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                        letterSpacing: 1,
                        color: AppColors.grey,
                      ),
                    ),
                  ),
                  Expanded(child: Divider(color: AppColors.grey)),
                ],
              ),

              const SizedBox(height: 20),

              /// Create Account
              SizedBox(
                width: double.infinity,
                child: OutlinedButton(
                  style: OutlinedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                    backgroundColor: AppColors.labelBackground,
                  ),
                  onPressed: () {},
                  child: Text(
                    "Create New Account",
                    style: AppTextStyles.bodyLarge,
                  ),
                ),
              ),

              const SizedBox(height: 50),

              /// Secure Access
              Row(
                children: [
                  Icon(Icons.verified_user, size: 10, color: AppColors.grey),
                  const SizedBox(width: 4),
                  Text(
                    'Secure Access',
                    style: AppTextStyles.label.copyWith(color: AppColors.grey),
                  ),
                  const Spacer(),
                  Icon(Icons.cloud_done, size: 10, color: AppColors.grey),
                  const SizedBox(width: 4),
                  Text(
                    'AI Powered',
                    style: AppTextStyles.label.copyWith(color: AppColors.grey),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  // ================= BACKGROUND =================

  Widget _blurCircle(Color color) {
    return Container(
      width: 300,
      height: 300,
      decoration: BoxDecoration(color: color, shape: BoxShape.circle),
    );
  }

  Widget _buildHorizontalImageList() {
    final List<String> images = [
      AppImages.frame1,
      AppImages.frame2,
      AppImages.frame3,
    ];

    return SizedBox(
      height: 130,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: images.length,
        separatorBuilder: (_, __) => const SizedBox(width: 16),
        itemBuilder: (context, index) {
          return ClipRRect(
            borderRadius: BorderRadius.circular(24),
            child: Image.asset(
              images[index],
              width: 140,
              height: 120,
              fit: BoxFit.cover,
            ),
          );
        },
      ),
    );
  }

  Widget _buildCard(BuildContext context) {
    return Container(padding: const EdgeInsets.all(20));
  }
}
