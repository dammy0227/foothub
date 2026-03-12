import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../app/controllers/product_controller.dart';
import '../../theme/colors.dart';
import '../../theme/dimensions.dart';
import '../../theme/text_styles.dart';
import '../../widgets/common/custom_textfield.dart';
import '../../widgets/common/product_card.dart';
import '../../widgets/layout/app_bar.dart';

class ProductListPage extends StatelessWidget {
  const ProductListPage({super.key});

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

  @override
  Widget build(BuildContext context) {
    final ProductController productController = Get.find<ProductController>();
    final TextEditingController searchController = TextEditingController();

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: CustomAppBar(title: 'All Products', showBackButton: true),
      body: Obx(() {
        if (productController.isListLoading.value) {
          return const Center(
            child: CircularProgressIndicator(color: AppColors.primary),
          );
        }

        final products = productController.products;

        return CustomScrollView(
          slivers: [
            // Search Section - Responsive padding
            SliverToBoxAdapter(
              child: Padding(
                padding: EdgeInsets.fromLTRB(
                  AppDimensions.paddingXL,
                  AppDimensions.paddingS,
                  AppDimensions.paddingXL,
                  AppDimensions.paddingXL,
                ),
                child: CustomTextField(
                  controller: searchController,
                  hintText: 'Search products...',
                  prefixIcon: Icons.search_rounded,
                  onChanged: (value) {
                    if (value.isNotEmpty) {
                      productController.searchProducts(value.trim());
                    }
                  },
                ),
              ),
            ),

            // Categories Section - Responsive
            SliverToBoxAdapter(
              child: Padding(
                padding: EdgeInsets.fromLTRB(
                  AppDimensions.paddingXL,
                  0,
                  0,
                  AppDimensions.paddingXL,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Padding(
                      padding: const EdgeInsets.only(
                        left: AppDimensions.paddingXS,
                        bottom: AppDimensions.paddingM,
                      ),
                      child: Text(
                        'Filter by Category',
                        style: AppTextStyles.bodyLarge.copyWith(
                          fontWeight: FontWeight.w600,
                          fontSize: AppDimensions.responsiveValue(
                            context: context,
                            mobile: AppDimensions.fontL,
                            tablet: AppDimensions.fontXL,
                            desktop: AppDimensions.fontXXL,
                          ),
                        ),
                      ),
                    ),
                    SizedBox(
                      height: AppDimensions.responsiveValue(
                        context: context,
                        mobile: 42,
                        tablet: 48,
                        desktop: 54,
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
                              child: Container(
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
                                      ? null
                                      : [
                                          BoxShadow(
                                            color: Colors.black.withOpacity(
                                              0.02,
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
                                          : FontWeight.normal,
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

            // Products count - Responsive
            SliverToBoxAdapter(
              child: Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: AppDimensions.paddingXL,
                  vertical: AppDimensions.paddingS,
                ),
                child: Text(
                  '${products.length} products found',
                  style: AppTextStyles.bodySmall.copyWith(
                    fontWeight: FontWeight.w500,
                    fontSize: AppDimensions.responsiveValue(
                      context: context,
                      mobile: AppDimensions.fontS,
                      tablet: AppDimensions.fontM,
                      desktop: AppDimensions.fontL,
                    ),
                  ),
                ),
              ),
            ),

            // Products grid - Responsive
            SliverPadding(
              padding: EdgeInsets.symmetric(
                horizontal: AppDimensions.paddingXL,
              ),
              sliver: Obx(() {
                final filteredProducts = productController.products;
                if (filteredProducts.isEmpty) {
                  return SliverToBoxAdapter(
                    child: Container(
                      height: AppDimensions.responsiveValue(
                        context: context,
                        mobile: 300,
                        tablet: 400,
                        desktop: 500,
                      ),
                      alignment: Alignment.center,
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.inbox_rounded,
                            size: AppDimensions.responsiveValue(
                              context: context,
                              mobile: 64,
                              tablet: 80,
                              desktop: 100,
                            ),
                            color: Colors.grey[400],
                          ),
                          const SizedBox(height: AppDimensions.paddingL),
                          Text(
                            'No products found',
                            style: AppTextStyles.heading4.copyWith(
                              fontSize: AppDimensions.responsiveValue(
                                context: context,
                                mobile: AppDimensions.fontXL,
                                tablet: AppDimensions.fontXXL,
                                desktop: 24,
                              ),
                            ),
                          ),
                          const SizedBox(height: AppDimensions.paddingS),
                          Text(
                            'Try adjusting your search or filter',
                            style: AppTextStyles.bodyMedium.copyWith(
                              fontSize: AppDimensions.responsiveValue(
                                context: context,
                                mobile: AppDimensions.fontM,
                                tablet: AppDimensions.fontL,
                                desktop: AppDimensions.fontXL,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                }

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
                  delegate: SliverChildBuilderDelegate((context, index) {
                    final product = filteredProducts[index];
                    return ProductCard(product: product);
                  }, childCount: filteredProducts.length),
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
