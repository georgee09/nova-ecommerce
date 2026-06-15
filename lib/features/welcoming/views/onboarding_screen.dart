import 'package:flutter/material.dart';
import 'package:nova_ecommerce/core/constants/app_colors.dart';
import 'package:nova_ecommerce/features/auth/views/login_screen.dart';
import 'package:nova_ecommerce/features/welcoming/widgets/onboarding_page_dot.dart';
import 'package:nova_ecommerce/features/welcoming/widgets/onboarding_primary_button.dart';
import 'package:nova_ecommerce/features/welcoming/widgets/onboarding_text_button.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _pageController = PageController();
  int _currentIndex = 0;

  static const List<_OnboardingPageData> _pages = [
    _OnboardingPageData(
      title: 'Shop smarter, not harder',
      subtitle:
          'Discover curated products, exclusive deals, and effortless checkout in one place.',
      icon: Icons.shopping_bag_outlined,
    ),
    _OnboardingPageData(
      title: 'Track orders with ease',
      subtitle:
          'Follow your delivery every step of the way with clear, real-time updates.',
      icon: Icons.local_shipping_outlined,
    ),
    _OnboardingPageData(
      title: 'Save favorites for later',
      subtitle:
          'Add favorites to your wishlist and checkout when you are ready.',
      icon: Icons.favorite_border,
    ),
  ];

  void _onPageChanged(int index) {
    setState(() {
      _currentIndex = index;
    });
  }

  void _nextAction() {
    if (_currentIndex < _pages.length - 1) {
      _pageController.nextPage(
        duration: const Duration(milliseconds: 400),
        curve: Curves.easeInOut,
      );
      return;
    }

    _goToLogin();
  }

  void _goToLogin() {
    Navigator.of(
      context,
    ).pushReplacement(MaterialPageRoute(builder: (_) => const LoginScreen()));
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        color: AppColors.backgroundDark,
        child: SafeArea(
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 24,
                  vertical: 18,
                ),
                child: Row(
                  children: [
                    OnboardingTextButton(label: 'Skip', onPressed: _goToLogin),
                    const Spacer(),
                    Text(
                      'Welcome',
                      style: Theme.of(
                        context,
                      ).textTheme.headlineSmall?.copyWith(
                        color: Colors.white,
                        fontSize: 28,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const Spacer(),
                    const SizedBox(width: 72),
                  ],
                ),
              ),
              Expanded(
                child: PageView.builder(
                  controller: _pageController,
                  itemCount: _pages.length,
                  onPageChanged: _onPageChanged,
                  itemBuilder: (context, index) {
                    final page = _pages[index];
                    return Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 24,
                        vertical: 12,
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          Expanded(
                            child: Container(
                              decoration: BoxDecoration(
                                color: Colors.white.withOpacity(0.18),
                                borderRadius: BorderRadius.circular(32),
                                border: Border.all(color: Colors.white24),
                              ),
                              child: Center(
                                child: CircleAvatar(
                                  radius: 64,
                                  backgroundColor: Colors.white.withOpacity(
                                    0.24,
                                  ),
                                  child: Icon(
                                    page.icon,
                                    size: 72,
                                    color: Colors.white,
                                  ),
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(height: 28),
                          Text(
                            page.title,
                            textAlign: TextAlign.center,
                            style: Theme.of(
                              context,
                            ).textTheme.headlineSmall?.copyWith(
                              color: Colors.white,
                              fontSize: 26,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          const SizedBox(height: 18),
                          Text(
                            page.subtitle,
                            textAlign: TextAlign.center,
                            style: Theme.of(context).textTheme.bodyLarge
                                ?.copyWith(color: Colors.white70, height: 1.5),
                          ),
                        ],
                      ),
                    );
                  },
                ),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(24, 0, 24, 24),
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: List.generate(
                        _pages.length,
                        (index) =>
                            OnboardingPageDot(isActive: index == _currentIndex),
                      ),
                    ),
                    const SizedBox(height: 20),
                    OnboardingPrimaryButton(
                      label:
                          _currentIndex == _pages.length - 1
                              ? 'Get Started'
                              : 'Next',
                      onPressed: _nextAction,
                    ),
                    const SizedBox(height: 12),
                    if (_currentIndex < _pages.length - 1)
                      OnboardingTextButton(
                        label: 'Already have an account? Log in',
                        onPressed: _goToLogin,
                      ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _OnboardingPageData {
  final String title;
  final String subtitle;
  final IconData icon;

  const _OnboardingPageData({
    required this.title,
    required this.subtitle,
    required this.icon,
  });
}
