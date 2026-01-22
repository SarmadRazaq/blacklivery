import 'package:flutter/material.dart';
import '../../core/constants/assets.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_text_styles.dart';
import '../widgets/logo.dart';
import '../widgets/custom_button.dart';
import 'signup_screen.dart';
import 'home_screen.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _pageController = PageController();
  int _currentPage = 0;

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  void _nextPage() {
    if (_currentPage < 4) {
      _pageController.nextPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    } else {
      // Navigate to Sign Up screen
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const SignUpScreen()),
      );
    }
  }

  void _previousPage() {
    if (_currentPage > 0) {
      _pageController.previousPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bgPri,
      body: PageView(
        controller: _pageController,
        onPageChanged: (index) {
          setState(() {
            _currentPage = index;
          });
        },
        children: [
          _buildScreen1(),
          _buildScreen2(),
          _buildScreen3(),
          _buildScreen4(),
          _buildScreen5(),
        ],
      ),
    );
  }

  // Screen 1: Welcome to BLACKLIVERY
  Widget _buildScreen1() {
    return LayoutBuilder(
      builder: (context, constraints) {
        final screenHeight = constraints.maxHeight;

        return Stack(
          fit: StackFit.expand,
          children: [
            // Car Image - bottom left
            Positioned(
              left: -100,
              top: (screenHeight / 2) - 60,
              width: 508,
              height: 309,
              child: Image.asset(
                AppAssets.screen1Car,
                fit: BoxFit.contain,
              ),
            ),
            // Content
            SafeArea(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 28),
                child: Column(
                  children: [
                    const SizedBox(height: 40),
                    Column(
                      children: [
                        Text(
                          'Welcome to',
                          style: AppTextStyles.body,
                          textAlign: TextAlign.center,
                        ),
                        const SizedBox(height: 20),
                        const Logo(),
                        const SizedBox(height: 20),
                        Text(
                          'Your seamless ride-hailing\nexperience starts here!',
                          style: AppTextStyles.body,
                          textAlign: TextAlign.center,
                        ),
                      ],
                    ),
                    const Spacer(),
                    _buildBottomControls(AppAssets.progressNav1, 'Continue'),
                    const SizedBox(height: 40),
                  ],
                ),
              ),
            ),
          ],
        );
      },
    );
  }

  // Screen 2: Flexible ride options
  Widget _buildScreen2() {
    return LayoutBuilder(
      builder: (context, constraints) {
        return Stack(
          fit: StackFit.expand,
          children: [
            // Car Image - centered on screen
            Center(
              child: SizedBox(
                height: 220,
                child: Image.asset(
                  AppAssets.screen2Car,
                  fit: BoxFit.contain,
                  errorBuilder: (context, error, stackTrace) => Image.asset(
                    AppAssets.screen1Car,
                    fit: BoxFit.contain,
                  ),
                ),
              ),
            ),
            // Content
            SafeArea(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 28),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 60),
                    Text(
                      'Flexible ride\noptions to\nsuit your\nneeds',
                      style: AppTextStyles.heading1,
                    ),
                    const SizedBox(height: 16),
                    Text(
                      'Pay with cash, credit/debit cards, or use your\nin-app wallet for a fast checkout',
                      style: AppTextStyles.bodySmall,
                    ),
                    const Spacer(),
                    _buildBottomControls(AppAssets.progressNav2, 'Continue'),
                    const SizedBox(height: 40),
                  ],
                ),
              ),
            ),
          ],
        );
      },
    );
  }

  // Screen 3: Track Rides in Real-Time
  Widget _buildScreen3() {
    return LayoutBuilder(
      builder: (context, constraints) {
        final screenWidth = constraints.maxWidth;

        return Stack(
          fit: StackFit.expand,
          children: [
            // Car Image - centered on screen and zoomed
            Center(
              child: SizedBox(
                width: screenWidth + 80,
                height: 300,
                child: Image.asset(
                  AppAssets.screen3Car,
                  fit: BoxFit.contain,
                ),
              ),
            ),
            // Content
            SafeArea(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 28),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 60),
                    Text(
                      'Track Rides\nin Real-Time',
                      style: AppTextStyles.heading1,
                    ),
                    const Spacer(),
                    _buildBottomControls(AppAssets.progressNav3, 'Continue'),
                    const SizedBox(height: 40),
                  ],
                ),
              ),
            ),
          ],
        );
      },
    );
  }

  // Screen 4: Safety Is Our Priority
  Widget _buildScreen4() {
    return LayoutBuilder(
      builder: (context, constraints) {
        return Stack(
          fit: StackFit.expand,
          children: [
            // Car Image - centered on screen
            Center(
              child: SizedBox(
                height: 240,
                child: Image.asset(
                  AppAssets.screen4Car,
                  fit: BoxFit.contain,
                  errorBuilder: (context, error, stackTrace) => Image.asset(
                    AppAssets.screen3Car,
                    fit: BoxFit.contain,
                  ),
                ),
              ),
            ),
            // Content
            SafeArea(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 28),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 60),
                    Text(
                      'Safety Is\nOur Priority',
                      style: AppTextStyles.heading1,
                    ),
                    const SizedBox(height: 16),
                    RichText(
                      text: TextSpan(
                        style: AppTextStyles.bodySmall,
                        children: [
                          const TextSpan(
                            text: 'In-app emergency button for quick support\nfrom local authorities or ',
                          ),
                          TextSpan(
                            text: 'BlackLivery',
                            style: AppTextStyles.bodySmall.copyWith(
                              color: AppColors.yellow90,
                            ),
                          ),
                          const TextSpan(text: '\nemergency team.'),
                        ],
                      ),
                    ),
                    const Spacer(),
                    _buildBottomControls(AppAssets.progressNav4, 'Continue'),
                    const SizedBox(height: 40),
                  ],
                ),
              ),
            ),
          ],
        );
      },
    );
  }

  // Screen 5: Book Rides with Ease
  Widget _buildScreen5() {
    return LayoutBuilder(
      builder: (context, constraints) {
        return Stack(
          fit: StackFit.expand,
          children: [
            // Car Image - centered on screen
            Center(
              child: SizedBox(
                height: 200,
                child: Image.asset(
                  AppAssets.screen5Car,
                  fit: BoxFit.contain,
                ),
              ),
            ),
            // Content
            SafeArea(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 28),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 60),
                    Text(
                      'Book Rides\nwith Ease',
                      style: AppTextStyles.heading1,
                    ),
                    const Spacer(),
                    _buildBottomControls(AppAssets.progressNav5, 'Get Started'),
                    const SizedBox(height: 40),
                  ],
                ),
              ),
            ),
          ],
        );
      },
    );
  }

  Widget _buildBottomControls(String progressAsset, String buttonText) {
    return Column(
      children: [
        GestureDetector(
          onTapUp: (details) {
            final tapX = details.localPosition.dx;
            final width = MediaQuery.of(context).size.width - 56; // padding
            if (tapX < width / 3) {
              _previousPage();
            } else if (tapX > width * 2 / 3) {
              _nextPage();
            }
          },
          child: Image.asset(
            progressAsset,
            height: 50,
            fit: BoxFit.contain,
          ),
        ),
        const SizedBox(height: 20),
        CustomButton.main(
          text: buttonText,
          onTap: _nextPage,
        ),
      ],
    );
  }
}
