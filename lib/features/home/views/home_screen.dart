import 'dart:math';

import 'package:flutter/material.dart';
import '../../../core/constants/app_colors.dart';
import '../viewmodels/home_viewmodel.dart';
import '../widgets/animated_home_header.dart';
import '../widgets/categories_section.dart';
import '../widgets/featured_card.dart';
import '../widgets/home_search_bar.dart';
import '../widgets/product_card.dart';
import '../widgets/section_title.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> with TickerProviderStateMixin {
  final HomeViewModel viewModel = HomeViewModel();
  final ScrollController _scrollController = ScrollController();
  String selectedCategory = 'All';
  double _scrollOffset = 0;

  late AnimationController _enterAnimationController;
  late Animation<double> _headerEnterAnimation;
  late Animation<double> _searchEnterAnimation;
  late Animation<double> _categoriesEnterAnimation;
  late Animation<double> _featuredEnterAnimation;
  late Animation<double> _productsEnterAnimation;

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_handleScroll);
    _setupEntranceAnimations();
  }

  void _setupEntranceAnimations() {
    _enterAnimationController = AnimationController(
      duration: const Duration(milliseconds: 1200),
      vsync: this,
    );

    _headerEnterAnimation = Tween<double>(begin: 0, end: 1).animate(
      CurvedAnimation(
        parent: _enterAnimationController,
        curve: const Interval(0.0, 0.3, curve: Curves.easeOut),
      ),
    );

    _searchEnterAnimation = Tween<double>(begin: 0, end: 1).animate(
      CurvedAnimation(
        parent: _enterAnimationController,
        curve: const Interval(0.15, 0.45, curve: Curves.easeOut),
      ),
    );

    _categoriesEnterAnimation = Tween<double>(begin: 0, end: 1).animate(
      CurvedAnimation(
        parent: _enterAnimationController,
        curve: const Interval(0.3, 0.6, curve: Curves.easeOut),
      ),
    );

    _featuredEnterAnimation = Tween<double>(begin: 0, end: 1).animate(
      CurvedAnimation(
        parent: _enterAnimationController,
        curve: const Interval(0.45, 0.75, curve: Curves.easeOut),
      ),
    );

    _productsEnterAnimation = Tween<double>(begin: 0, end: 1).animate(
      CurvedAnimation(
        parent: _enterAnimationController,
        curve: const Interval(0.6, 0.9, curve: Curves.easeOut),
      ),
    );

    _enterAnimationController.forward();
  }

  @override
  void dispose() {
    _scrollController.removeListener(_handleScroll);
    _scrollController.dispose();
    _enterAnimationController.dispose();
    super.dispose();
  }

  void _handleScroll() {
    setState(() {
      _scrollOffset = _scrollController.offset;
    });
  }

  double get _headerOpacity => (1 - (_scrollOffset / 180)).clamp(0.0, 1.0);

  double get _searchBarOpacity => (1 - (_scrollOffset / 220)).clamp(0.0, 1.0);

  double get _headerTranslation => min(_scrollOffset * 0.24, 30.0);

  double get _featuredScale => (1 - (_scrollOffset / 1500)).clamp(0.96, 1.0);

  Widget _buildAnimatedEntry({
    required Animation<double> animation,
    required Widget child,
  }) {
    return AnimatedBuilder(
      animation: animation,
      builder: (context, _) {
        final slideValue = (1 - animation.value) * 30;
        return Transform.translate(
          offset: Offset(0, slideValue),
          child: Opacity(
            opacity: animation.value,
            child: child,
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final products = viewModel.productsForCategory(selectedCategory);

    return Scaffold(
      backgroundColor: AppColors.backgroundDark,
      body: SafeArea(
        child: CustomScrollView(
          controller: _scrollController,
          physics: const BouncingScrollPhysics(),
          slivers: [
            SliverPadding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              sliver: SliverList(
                delegate: SliverChildListDelegate(
                  [
                    const SizedBox(height: 24),
                    _buildAnimatedEntry(
                      animation: _headerEnterAnimation,
                      child: AnimatedHomeHeader(
                        opacity: _headerOpacity,
                        translation: _headerTranslation,
                      ),
                    ),
                    const SizedBox(height: 24),
                    _buildAnimatedEntry(
                      animation: _searchEnterAnimation,
                      child: HomeSearchBar(opacity: _searchBarOpacity),
                    ),
                    const SizedBox(height: 24),
                    _buildAnimatedEntry(
                      animation: _categoriesEnterAnimation,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          SectionTitle(
                            title: 'Categories',
                            scrollOffset: _scrollOffset,
                          ),
                          const SizedBox(height: 16),
                          CategoriesSection(
                            categories: viewModel.categories,
                            selectedCategory: selectedCategory,
                            onCategoryChanged: (category) {
                              setState(() {
                                selectedCategory = category;
                              });
                            },
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 24),
                    _buildAnimatedEntry(
                      animation: _featuredEnterAnimation,
                      child: FeaturedCard(
                        products: viewModel.featuredProducts,
                        scale: _featuredScale,
                      ),
                    ),
                    const SizedBox(height: 28),
                    _buildAnimatedEntry(
                      animation: _productsEnterAnimation,
                      child: SectionTitle(
                        title: 'Popular products',
                        subtitle: '${products.length} items',
                        scrollOffset: _scrollOffset,
                      ),
                    ),
                    const SizedBox(height: 18),
                  ],
                ),
              ),
            ),
            SliverPadding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              sliver: SliverGrid(
                delegate: SliverChildBuilderDelegate(
                  (context, index) {
                    final product = products[index];
                    return HomeProductCard(product: product);
                  },
                  childCount: products.length,
                ),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 16,
                  mainAxisSpacing: 16,
                  childAspectRatio: 0.68,
                ),
              ),
            ),
            SliverToBoxAdapter(
              child: const SizedBox(height: 30),
            ),
          ],
        ),
      ),
    );
  }
}
