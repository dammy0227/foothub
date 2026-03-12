import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../app/controllers/product_controller.dart';
import '../../app/controllers/auth_controller.dart';
import '../../theme/colors.dart';
import '../../theme/dimensions.dart';
import '../../theme/text_styles.dart';
import '../../widgets/common/custom_textfield.dart';
import '../../widgets/common/product_card.dart';
import 'product_list_page.dart';

class HomeTab extends StatelessWidget {
  const HomeTab({super.key});

  final List<String> categories = const [
    "All",
    "Nike",
    "Adidas",
    "Puma",
    "Under Armour",
    "Reebok",
    "Asics",
    "New Balance",
  ];

  // Banner images for carousel
  final List<Map<String, String>> banners = const [
    {
      'image':
          'https://images.unsplash.com/photo-1588361861040-ac9b1018f6d5?w=600&auto=format&fit=crop&q=60&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxzZWFyY2h8MTB8fHNuZWFrZXJ8ZW58MHx8MHx8fDA%3D',
      'title': 'Summer Sale',
      'subtitle': 'Up to 50% off',
    },
    {
      'image':
          'https://images.unsplash.com/photo-1706550633432-81f54bc01657?q=80&w=687&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D',
      'title': 'New Arrivals',
      'subtitle': 'Check out the latest styles',
    },
    {
      'image':
          'https://images.unsplash.com/photo-1641518642328-e19fd388774b?w=600&auto=format&fit=crop&q=60&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxzZWFyY2h8Njl8fHNob2UlMjBibHVlJTIwZm9yJTIwbWVuJTIwc25lYWtlcnN8ZW58MHx8MHx8fDA%3D',
      'title': 'Limited Edition',
      'subtitle': 'Shop exclusive drops',
    },
  ];

  @override
  Widget build(BuildContext context) {
    final ProductController productController = Get.find<ProductController>();
    final AuthController authController = Get.find<AuthController>();
    final TextEditingController searchController = TextEditingController();
    final userName = authController.currentUser.value?.fullName ?? 'Guest';

    return Scaffold(
      backgroundColor: AppColors.background,
      body: Obx(() {
        if (productController.isListLoading.value) {
          return const Center(
            child: CircularProgressIndicator(color: AppColors.primary),
          );
        }

        return CustomScrollView(
          slivers: [
            // Enhanced Header Section with Gradient
            SliverToBoxAdapter(
              child: Container(
                padding: EdgeInsets.fromLTRB(
                  AppDimensions.paddingXXL,
                  AppDimensions.isMobile(context) ? 56 : 70,
                  AppDimensions.paddingXXL,
                  AppDimensions.paddingXL,
                ),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [AppColors.primary, AppColors.primaryLight],
                  ),
                  borderRadius: const BorderRadius.only(
                    bottomLeft: Radius.circular(32),
                    bottomRight: Radius.circular(32),
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: AppColors.primary.withOpacity(0.3),
                      blurRadius: 20,
                      offset: const Offset(0, 10),
                    ),
                  ],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Welcome back,',
                              style: TextStyle(
                                color: Colors.white.withOpacity(0.8),
                                fontSize: AppDimensions.fontM,
                                letterSpacing: 0.5,
                              ),
                            ),
                            const SizedBox(height: 6),
                            Text(
                              userName.split(' ').first,
                              style: AppTextStyles.heading2.copyWith(
                                color: Colors.white,
                                fontSize: AppDimensions.responsiveValue(
                                  context: context,
                                  mobile: 28,
                                  tablet: 34,
                                  desktop: 40,
                                ),
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                        Container(
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            border: Border.all(
                              color: Colors.white.withOpacity(0.3),
                              width: 2,
                            ),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.white.withOpacity(0.2),
                                blurRadius: 10,
                                spreadRadius: 2,
                              ),
                            ],
                          ),
                          child: CircleAvatar(
                            radius: AppDimensions.responsiveValue(
                              context: context,
                              mobile: 28,
                              tablet: 34,
                              desktop: 40,
                            ),
                            backgroundColor: Colors.white.withOpacity(0.2),
                            child: Icon(
                              Icons.person_outline_rounded,
                              color: Colors.white,
                              size: AppDimensions.responsiveValue(
                                context: context,
                                mobile: 30,
                                tablet: 36,
                                desktop: 42,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: AppDimensions.paddingXL),

                    // Enhanced Search Field with Shadow
                    Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(
                          AppDimensions.radiusL,
                        ),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.1),
                            blurRadius: 20,
                            offset: const Offset(0, 8),
                          ),
                        ],
                      ),
                      child: CustomTextField(
                        controller: searchController,
                        hintText: 'Search for shoes...',
                        prefixIcon: Icons.search_rounded,
                        onChanged: (value) {
                          if (value.isNotEmpty) {
                            productController.searchProducts(value.trim());
                          }
                        },
                      ),
                    ),
                  ],
                ),
              ),
            ),

            // Banner Carousel Section
            SliverToBoxAdapter(
              child: Padding(
                padding: EdgeInsets.fromLTRB(
                  AppDimensions.paddingXXL,
                  AppDimensions.paddingXL,
                  AppDimensions.paddingXXL,
                  AppDimensions.paddingL,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Padding(
                      padding: const EdgeInsets.only(
                        left: AppDimensions.paddingXS,
                      ),
                      child: Text(
                        'Special Offers',
                        style: AppTextStyles.heading4.copyWith(
                          fontSize: AppDimensions.responsiveValue(
                            context: context,
                            mobile: AppDimensions.fontXL,
                            tablet: AppDimensions.fontXXL,
                            desktop: 24,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: AppDimensions.paddingM),
                    SizedBox(
                      height: AppDimensions.responsiveValue(
                        context: context,
                        mobile: 160,
                        tablet: 180,
                        desktop: 200,
                      ),
                      child: ListView.builder(
                        scrollDirection: Axis.horizontal,
                        itemCount: banners.length,
                        physics: const BouncingScrollPhysics(),
                        itemBuilder: (context, index) {
                          return Container(
                            width: AppDimensions.responsiveValue(
                              context: context,
                              mobile: 280,
                              tablet: 300,
                              desktop: 320,
                            ),
                            margin: EdgeInsets.only(
                              right: AppDimensions.paddingM,
                            ),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(
                                AppDimensions.radiusL,
                              ),
                              image: DecorationImage(
                                image: NetworkImage(banners[index]['image']!),
                                fit: BoxFit.cover,
                              ),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black.withOpacity(0.1),
                                  blurRadius: 10,
                                  offset: const Offset(0, 4),
                                ),
                              ],
                            ),
                            child: Container(
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(
                                  AppDimensions.radiusL,
                                ),
                                gradient: LinearGradient(
                                  begin: Alignment.bottomCenter,
                                  end: Alignment.topCenter,
                                  colors: [
                                    Colors.black.withOpacity(0.6),
                                    Colors.transparent,
                                  ],
                                ),
                              ),
                              child: Padding(
                                padding: const EdgeInsets.all(
                                  AppDimensions.paddingL,
                                ),
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.end,
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      banners[index]['title']!,
                                      style: AppTextStyles.heading4.copyWith(
                                        color: Colors.white,
                                        fontSize: AppDimensions.responsiveValue(
                                          context: context,
                                          mobile: AppDimensions.fontL,
                                          tablet: AppDimensions.fontXL,
                                          desktop: AppDimensions.fontXXL,
                                        ),
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                    const SizedBox(height: 4),
                                    Text(
                                      banners[index]['subtitle']!,
                                      style: AppTextStyles.bodyMedium.copyWith(
                                        color: Colors.white.withOpacity(0.9),
                                        fontSize: AppDimensions.responsiveValue(
                                          context: context,
                                          mobile: AppDimensions.fontS,
                                          tablet: AppDimensions.fontM,
                                          desktop: AppDimensions.fontL,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          );
                        },
                      ),
                    ),
                  ],
                ),
              ),
            ),

            // Categories Section with Enhanced Design
            SliverToBoxAdapter(
              child: Padding(
                padding: EdgeInsets.fromLTRB(
                  AppDimensions.paddingXXL,
                  0,
                  AppDimensions.paddingXXL,
                  AppDimensions.paddingL,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'Shop by Category',
                          style: AppTextStyles.heading4.copyWith(
                            fontSize: AppDimensions.responsiveValue(
                              context: context,
                              mobile: AppDimensions.fontXL,
                              tablet: AppDimensions.fontXXL,
                              desktop: 24,
                            ),
                          ),
                        ),
                        TextButton(
                          onPressed: () {
                            // Navigate to all categories
                          },
                          style: TextButton.styleFrom(
                            foregroundColor: AppColors.primary,
                          ),
                          child: Text(
                            'View All',
                            style: AppTextStyles.bodyMedium.copyWith(
                              color: AppColors.primary,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: AppDimensions.paddingM),
                    SizedBox(
                      height: AppDimensions.responsiveValue(
                        context: context,
                        mobile: 45,
                        tablet: 50,
                        desktop: 55,
                      ),
                      child: Obx(() {
                        final selectedCategory =
                            productController.selectedCategory.value;
                        return ListView.builder(
                          scrollDirection: Axis.horizontal,
                          itemCount: categories.length,
                          physics: const BouncingScrollPhysics(),
                          itemBuilder: (context, index) {
                            final category = categories[index];
                            final isSelected = selectedCategory == category;

                            return GestureDetector(
                              onTap: () {
                                if (category == 'All') {
                                  productController.clearFilter();
                                } else {
                                  productController.filterByCategory(category);
                                }
                              },
                              child: AnimatedContainer(
                                duration: const Duration(milliseconds: 200),
                                margin: const EdgeInsets.only(
                                  right: AppDimensions.marginS,
                                ),
                                padding: EdgeInsets.symmetric(
                                  horizontal: AppDimensions.responsiveValue(
                                    context: context,
                                    mobile: AppDimensions.paddingXL,
                                    tablet: AppDimensions.paddingXXL,
                                    desktop: 32,
                                  ),
                                ),
                                decoration: BoxDecoration(
                                  color: isSelected
                                      ? AppColors.primary
                                      : Colors.white,
                                  borderRadius: BorderRadius.circular(
                                    AppDimensions.radiusXL,
                                  ),
                                  border: Border.all(
                                    color: isSelected
                                        ? Colors.transparent
                                        : Colors.grey[300]!,
                                    width: 1,
                                  ),
                                  boxShadow: isSelected
                                      ? [
                                          BoxShadow(
                                            color: AppColors.primary
                                                .withOpacity(0.3),
                                            blurRadius: 8,
                                            offset: const Offset(0, 4),
                                          ),
                                        ]
                                      : [
                                          BoxShadow(
                                            color: Colors.black.withOpacity(
                                              0.05,
                                            ),
                                            blurRadius: 4,
                                            offset: const Offset(0, 2),
                                          ),
                                        ],
                                ),
                                child: Center(
                                  child: Text(
                                    category,
                                    style: AppTextStyles.bodyMedium.copyWith(
                                      color: isSelected
                                          ? Colors.white
                                          : Colors.grey[700],
                                      fontWeight: isSelected
                                          ? FontWeight.w600
                                          : FontWeight.w500,
                                      fontSize: AppDimensions.responsiveValue(
                                        context: context,
                                        mobile: AppDimensions.fontM,
                                        tablet: AppDimensions.fontL,
                                        desktop: AppDimensions.fontXL,
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            );
                          },
                        );
                      }),
                    ),
                  ],
                ),
              ),
            ),

            // Products Header with Decorative Element
            SliverToBoxAdapter(
              child: Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: AppDimensions.paddingXXL,
                  vertical: AppDimensions.paddingS,
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        Container(
                          width: 4,
                          height: 24,
                          decoration: BoxDecoration(
                            color: AppColors.primary,
                            borderRadius: BorderRadius.circular(2),
                          ),
                        ),
                        const SizedBox(width: AppDimensions.paddingS),
                        Text(
                          'Featured Products',
                          style: AppTextStyles.heading3.copyWith(
                            fontSize: AppDimensions.responsiveValue(
                              context: context,
                              mobile: AppDimensions.fontXL,
                              tablet: AppDimensions.fontXXL,
                              desktop: 24,
                            ),
                          ),
                        ),
                      ],
                    ),
                    Container(
                      decoration: BoxDecoration(
                        color: AppColors.primary.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(
                          AppDimensions.radiusXL,
                        ),
                      ),
                      child: TextButton(
                        onPressed: () => Get.to(() => const ProductListPage()),
                        style: TextButton.styleFrom(
                          foregroundColor: AppColors.primary,
                          padding: EdgeInsets.symmetric(
                            horizontal: AppDimensions.responsiveValue(
                              context: context,
                              mobile: AppDimensions.paddingM,
                              tablet: AppDimensions.paddingL,
                              desktop: AppDimensions.paddingXL,
                            ),
                            vertical: AppDimensions.paddingS,
                          ),
                        ),
                        child: Row(
                          children: [
                            Text(
                              'See All',
                              style: AppTextStyles.bodyMedium.copyWith(
                                color: AppColors.primary,
                                fontWeight: FontWeight.w600,
                                fontSize: AppDimensions.responsiveValue(
                                  context: context,
                                  mobile: AppDimensions.fontM,
                                  tablet: AppDimensions.fontL,
                                  desktop: AppDimensions.fontXL,
                                ),
                              ),
                            ),
                            const SizedBox(width: 4),
                            Icon(
                              Icons.arrow_forward_rounded,
                              size: AppDimensions.responsiveValue(
                                context: context,
                                mobile: 16,
                                tablet: 18,
                                desktop: 20,
                              ),
                              color: AppColors.primary,
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),

            // Products Grid with Enhanced Cards
            SliverPadding(
              padding: EdgeInsets.symmetric(
                horizontal: AppDimensions.paddingXXL,
              ),
              sliver: Obx(() {
                final filteredProducts = productController.products;
                if (filteredProducts.isEmpty) {
                  return SliverToBoxAdapter(
                    child: Container(
                      height: 200,
                      alignment: Alignment.center,
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.inbox_rounded,
                            size: AppDimensions.responsiveValue(
                              context: context,
                              mobile: 48,
                              tablet: 64,
                              desktop: 80,
                            ),
                            color: Colors.grey[400],
                          ),
                          const SizedBox(height: AppDimensions.paddingM),
                          Text(
                            'No products found',
                            style: AppTextStyles.bodyMedium.copyWith(
                              fontSize: AppDimensions.responsiveValue(
                                context: context,
                                mobile: AppDimensions.fontM,
                                tablet: AppDimensions.fontL,
                                desktop: AppDimensions.fontXL,
                              ),
                            ),
                          ),
                          const SizedBox(height: AppDimensions.paddingS),
                          ElevatedButton(
                            onPressed: () {
                              productController.clearFilter();
                            },
                            style: ElevatedButton.styleFrom(
                              backgroundColor: AppColors.primary,
                              foregroundColor: Colors.white,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(
                                  AppDimensions.radiusM,
                                ),
                              ),
                            ),
                            child: const Text('Clear Filters'),
                          ),
                        ],
                      ),
                    ),
                  );
                }

                int maxProducts = AppDimensions.isDesktop(context)
                    ? 8
                    : AppDimensions.isTablet(context)
                    ? 6
                    : 4;

                return SliverGrid(
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: AppDimensions.gridColumns(context),
                    childAspectRatio: AppDimensions.responsiveValue(
                      context: context,
                      mobile: 0.65,
                      tablet: 0.7,
                      desktop: 0.75,
                    ),
                    crossAxisSpacing: AppDimensions.gridSpacingL,
                    mainAxisSpacing: AppDimensions.gridSpacingL,
                  ),
                  delegate: SliverChildBuilderDelegate(
                    (context, index) {
                      if (index >= maxProducts) return null;
                      final product = filteredProducts[index];
                      return ProductCard(product: product);
                    },
                    childCount: filteredProducts.length > maxProducts
                        ? maxProducts
                        : filteredProducts.length,
                  ),
                );
              }),
            ),

            const SliverPadding(padding: EdgeInsets.only(bottom: 24)),
          ],
        );
      }),
    );
  }
}
