import 'package:flutter/material.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/theme/image.dart';
import '../../../auth/presentation/screens/login-screen.dart';
import '../widgets/onboarding_page.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _controller = PageController();
  int currentIndex = 0;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();

    for (var img in [
      AppImages.onboardingImage1,
      AppImages.onboardingImage2,
      AppImages.onboardingImage3,
      AppImages.onboardingImage4,
      AppImages.onboardingImage5,
      AppImages.onboardingImage6,
    ]) {
      precacheImage(AssetImage(img), context);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            // Header
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 40),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    "JalKrishi AI",
                    style: AppTextStyles.headlineLarge,
                  ),
                  Row(
                    children: [
                      _langChip("ENGLISH", true),
                      const SizedBox(width: 8),
                      _langChip("हिंदी", false),
                    ],
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),

            // PageView
            Expanded(
              child: PageView(
                controller: _controller,
                onPageChanged: (i) => setState(() => currentIndex = i),
                children: const [
                  OnboardingPage(
                    image: AppImages.onboardingImage1,
                    title: 'Smart Farming ',
                    highlight: 'Evolved.',
                    description:
                        'Harness the power of AI to transform traditional methods into data-driven growth.',
                  ),
                  OnboardingPage(
                    image: AppImages.onboardingImage2,
                    title: 'Smart Soil Analysis ',
                    highlight: 'for precision farming.',
                    description:
                        'Harness the power of AI to transform traditional methods into data-driven growth.',
                  ),
                  OnboardingPage(
                    image: AppImages.onboardingImage3,
                    title: 'Smart Farming ',
                    highlight: 'Evolved.',
                    description:
                        'Harness the power of AI to transform traditional methods into data-driven growth.',
                  ),
                  OnboardingPage(
                    image: AppImages.onboardingImage4,
                    title: 'Marketplace',
                    highlight: 'for crops.',
                    description: 'Buy and sell your produce with ease.',
                  ),
                  OnboardingPage(
                    image: AppImages.onboardingImage5,
                    title: 'Smart Pest Control',
                    highlight: 'with AI',
                    description:
                        'Detect and eliminate pests with intelligent automation.',
                  ),
                  OnboardingPage(
                    image: AppImages.onboardingImage6,
                    title: 'Smart Irrigation',
                    highlight: 'Evolved.',
                    description:
                        'Harness the power of AI to transform traditional methods into data-driven growth.',
                  ),
                ],
              ),
            ),

            // Indicator
            SmoothPageIndicator(
              controller: _controller,
              count: 6, // since you have 3 pages
              effect: ExpandingDotsEffect(
                activeDotColor: AppColors.tertiaryDark,
                dotColor: Colors.grey.shade400,
                dotHeight: 6,
                dotWidth: 6,
                expansionFactor: 3, // 👈 makes active dot longer (premium look)
                spacing: 6,
              ),
            ),
            const SizedBox(height: 20),

            // Bottom Buttons
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  TextButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => AuthScreen()),
                      );
                    },
                    child: Text(
                      "SKIP",
                      style: TextStyle(color: AppColors.naturelGreen),
                    ),
                  ),

                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.primaryDark,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 30,
                        vertical: 16,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(30),
                      ),
                    ),
                    onPressed: () {
                      if (currentIndex < 5) {
                        _controller.nextPage(
                          duration: const Duration(milliseconds: 300),
                          curve: Curves.ease,
                        );
                      } else {
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (context) => AuthScreen()),
                        );
                      }
                    },
                    child: const Row(
                      children: [
                        Text("Next"),
                        SizedBox(width: 8),
                        Icon(Icons.arrow_forward),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  Widget _langChip(String text, bool active) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
      decoration: BoxDecoration(
        color: active ? Colors.grey.shade200 : AppColors.transparentPrimary,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(text),
    );
  }
}
