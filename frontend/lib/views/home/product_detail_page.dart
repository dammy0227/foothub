import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../app/controllers/product_controller.dart';
import '../../app/controllers/cart_controller.dart';
import '../../app/models/product_model.dart';
import '../../theme/colors.dart';
import '../../theme/dimensions.dart';
import '../../theme/text_styles.dart';
import '../../widgets/common/custom_button.dart';

class ProductDetailPage extends StatefulWidget {
  final String productId;

  const ProductDetailPage({super.key, required this.productId});

  @override
  State<ProductDetailPage> createState() => _ProductDetailPageState();
}

class _ProductDetailPageState extends State<ProductDetailPage> {
  final ProductController productController = Get.find<ProductController>();
  final CartController cartController = Get.find<CartController>();

  int selectedSize = 0;
  String selectedColor = '';
  int quantity = 1;

  @override
  void initState() {
    super.initState();
    productController.fetchProductById(widget.productId);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Obx(() {
        if (productController.isDetailLoading.value ||
            productController.selectedProduct.value == null) {
          return const Center(
            child: CircularProgressIndicator(color: AppColors.primary),
          );
        }

        final ProductModel product = productController.selectedProduct.value!;
        selectedSize = selectedSize == 0 && product.sizes.isNotEmpty
            ? product.sizes[0]
            : selectedSize;
        selectedColor = selectedColor.isEmpty && product.colors.isNotEmpty
            ? product.colors[0]
            : selectedColor;

        final displayImage = product.images.isNotEmpty
            ? product.images[0]
            : 'https://via.placeholder.com/500x500.png?text=No+Image';

        return CustomScrollView(
          slivers: [
            // App Bar with Image - Responsive height
            SliverAppBar(
              expandedHeight: AppDimensions.responsiveValue(
                context: context,
                mobile: 300,
                tablet: 350,
                desktop: 400,
              ),
              pinned: true,
              backgroundColor: Colors.white,
              flexibleSpace: FlexibleSpaceBar(
                background: Container(
                  color: Colors.grey[50],
                  child: Image.network(
                    displayImage,
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) {
                      return Container(
                        color: Colors.grey[200],
                        child: Center(
                          child: Icon(
                            Icons.image_not_supported,
                            size: AppDimensions.responsiveValue(
                              context: context,
                              mobile: 50,
                              tablet: 70,
                              desktop: 100,
                            ),
                            color: Colors.grey,
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ),
            ),

            // Product Details
            SliverToBoxAdapter(
              child: Container(
                decoration: const BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
                ),
                child: Padding(
                  padding: AppDimensions.screenPadding(context),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Product Name and Price Row
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Expanded(
                            child: Text(
                              product.name,
                              style: AppTextStyles.heading2.copyWith(
                                fontSize: AppDimensions.responsiveValue(
                                  context: context,
                                  mobile: 20,
                                  tablet: 22,
                                  desktop: 24,
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(width: 16),
                          Container(
                            padding: EdgeInsets.symmetric(
                              horizontal: AppDimensions.responsiveValue(
                                context: context,
                                mobile: AppDimensions.paddingM,
                                tablet: AppDimensions.paddingL,
                                desktop: AppDimensions.paddingXL,
                              ),
                              vertical: AppDimensions.paddingXS,
                            ),
                            decoration: BoxDecoration(
                              color: AppColors.primary.withOpacity(0.1),
                              borderRadius: BorderRadius.circular(
                                AppDimensions.radiusXL,
                              ),
                            ),
                            child: Text(
                              "\$${product.price.toStringAsFixed(2)}",
                              style: AppTextStyles.heading4.copyWith(
                                color: AppColors.primary,
                                fontSize: AppDimensions.responsiveValue(
                                  context: context,
                                  mobile: 18,
                                  tablet: 20,
                                  desktop: 22,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),

                      const SizedBox(height: 16),

                      // Rating Section - Responsive
                      Row(
                        children: [
                          Container(
                            padding: EdgeInsets.symmetric(
                              horizontal: AppDimensions.paddingS,
                              vertical: AppDimensions.paddingXS,
                            ),
                            decoration: BoxDecoration(
                              color: Colors.amber[50],
                              borderRadius: BorderRadius.circular(
                                AppDimensions.radiusM,
                              ),
                            ),
                            child: Row(
                              children: [
                                Icon(
                                  Icons.star_rounded,
                                  color: Colors.amber[700],
                                  size: AppDimensions.responsiveValue(
                                    context: context,
                                    mobile: 16,
                                    tablet: 18,
                                    desktop: 20,
                                  ),
                                ),
                                const SizedBox(width: 4),
                                Text(
                                  product.ratings.toStringAsFixed(1),
                                  style: AppTextStyles.bodyMedium.copyWith(
                                    fontWeight: FontWeight.w600,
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
                          const SizedBox(width: 8),
                          Text(
                            "(${product.numReviews} reviews)",
                            style: AppTextStyles.bodyMedium.copyWith(
                              color: Colors.grey[600],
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

                      const SizedBox(height: 24),

                      // Description
                      Text(
                        "Description",
                        style: AppTextStyles.heading4.copyWith(
                          fontSize: AppDimensions.responsiveValue(
                            context: context,
                            mobile: AppDimensions.fontL,
                            tablet: AppDimensions.fontXL,
                            desktop: AppDimensions.fontXXL,
                          ),
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        product.description,
                        style: AppTextStyles.bodyLarge.copyWith(
                          color: Colors.grey[700],
                          height: 1.5,
                          fontSize: AppDimensions.responsiveValue(
                            context: context,
                            mobile: AppDimensions.fontM,
                            tablet: AppDimensions.fontL,
                            desktop: AppDimensions.fontXL,
                          ),
                        ),
                      ),

                      const SizedBox(height: 32),

                      // Size Selection
                      Text(
                        "Select Size",
                        style: AppTextStyles.heading4.copyWith(
                          fontSize: AppDimensions.responsiveValue(
                            context: context,
                            mobile: AppDimensions.fontL,
                            tablet: AppDimensions.fontXL,
                            desktop: AppDimensions.fontXXL,
                          ),
                        ),
                      ),
                      const SizedBox(height: 12),
                      Wrap(
                        spacing: AppDimensions.paddingM,
                        runSpacing: AppDimensions.paddingM,
                        children: product.sizes.map((size) {
                          final isSelected = selectedSize == size;
                          return GestureDetector(
                            onTap: () {
                              setState(() {
                                selectedSize = size;
                              });
                            },
                            child: Container(
                              width: AppDimensions.responsiveValue(
                                context: context,
                                mobile: 50,
                                tablet: 55,
                                desktop: 60,
                              ),
                              height: AppDimensions.responsiveValue(
                                context: context,
                                mobile: 40,
                                tablet: 45,
                                desktop: 50,
                              ),
                              decoration: BoxDecoration(
                                color: isSelected
                                    ? AppColors.primary
                                    : Colors.grey[100],
                                borderRadius: BorderRadius.circular(
                                  AppDimensions.radiusS,
                                ),
                                border: isSelected
                                    ? null
                                    : Border.all(color: Colors.grey[300]!),
                              ),
                              child: Center(
                                child: Text(
                                  size.toString(),
                                  style: AppTextStyles.bodyLarge.copyWith(
                                    color: isSelected
                                        ? Colors.white
                                        : Colors.grey[800],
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
                        }).toList(),
                      ),

                      const SizedBox(height: 32),

                      // Color Selection
                      Text(
                        "Select Color",
                        style: AppTextStyles.heading4.copyWith(
                          fontSize: AppDimensions.responsiveValue(
                            context: context,
                            mobile: AppDimensions.fontL,
                            tablet: AppDimensions.fontXL,
                            desktop: AppDimensions.fontXXL,
                          ),
                        ),
                      ),
                      const SizedBox(height: 12),
                      Wrap(
                        spacing: AppDimensions.paddingM,
                        runSpacing: AppDimensions.paddingM,
                        children: product.colors.map((color) {
                          final isSelected = selectedColor == color;
                          return GestureDetector(
                            onTap: () {
                              setState(() {
                                selectedColor = color;
                              });
                            },
                            child: Container(
                              padding: EdgeInsets.symmetric(
                                horizontal: AppDimensions.responsiveValue(
                                  context: context,
                                  mobile: AppDimensions.paddingL,
                                  tablet: AppDimensions.paddingXL,
                                  desktop: 24,
                                ),
                                vertical: AppDimensions.responsiveValue(
                                  context: context,
                                  mobile: AppDimensions.paddingS,
                                  tablet: AppDimensions.paddingM,
                                  desktop: AppDimensions.paddingL,
                                ),
                              ),
                              decoration: BoxDecoration(
                                color: isSelected
                                    ? AppColors.primary
                                    : Colors.grey[100],
                                borderRadius: BorderRadius.circular(
                                  AppDimensions.radiusXL,
                                ),
                                border: isSelected
                                    ? null
                                    : Border.all(color: Colors.grey[300]!),
                              ),
                              child: Text(
                                color,
                                style: AppTextStyles.bodyLarge.copyWith(
                                  color: isSelected
                                      ? Colors.white
                                      : Colors.grey[800],
                                  fontSize: AppDimensions.responsiveValue(
                                    context: context,
                                    mobile: AppDimensions.fontM,
                                    tablet: AppDimensions.fontL,
                                    desktop: AppDimensions.fontXL,
                                  ),
                                ),
                              ),
                            ),
                          );
                        }).toList(),
                      ),

                      const SizedBox(height: 32),

                      // Quantity Selector - Responsive
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            "Quantity",
                            style: AppTextStyles.heading4.copyWith(
                              fontSize: AppDimensions.responsiveValue(
                                context: context,
                                mobile: AppDimensions.fontL,
                                tablet: AppDimensions.fontXL,
                                desktop: AppDimensions.fontXXL,
                              ),
                            ),
                          ),
                          Container(
                            decoration: BoxDecoration(
                              color: Colors.grey[100],
                              borderRadius: BorderRadius.circular(
                                AppDimensions.radiusXXL,
                              ),
                            ),
                            child: Row(
                              children: [
                                IconButton(
                                  icon: const Icon(Icons.remove_rounded),
                                  onPressed: quantity > 1
                                      ? () {
                                          setState(() => quantity--);
                                        }
                                      : null,
                                  color: quantity > 1
                                      ? AppColors.primary
                                      : Colors.grey,
                                  iconSize: AppDimensions.responsiveValue(
                                    context: context,
                                    mobile: 18,
                                    tablet: 20,
                                    desktop: 22,
                                  ),
                                ),
                                Container(
                                  width: AppDimensions.responsiveValue(
                                    context: context,
                                    mobile: 40,
                                    tablet: 50,
                                    desktop: 60,
                                  ),
                                  alignment: Alignment.center,
                                  child: Text(
                                    quantity.toString(),
                                    style: AppTextStyles.heading4.copyWith(
                                      fontSize: AppDimensions.responsiveValue(
                                        context: context,
                                        mobile: 16,
                                        tablet: 18,
                                        desktop: 20,
                                      ),
                                    ),
                                  ),
                                ),
                                IconButton(
                                  icon: const Icon(Icons.add_rounded),
                                  onPressed: () {
                                    setState(() => quantity++);
                                  },
                                  color: AppColors.primary,
                                  iconSize: AppDimensions.responsiveValue(
                                    context: context,
                                    mobile: 18,
                                    tablet: 20,
                                    desktop: 22,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),

                      const SizedBox(height: 40),

                      // Add to Cart Button - Responsive height
                      CustomButton(
                        text: "Add to Cart",
                        onPressed: () async {
                          await cartController.addToCart(
                            product.id,
                            quantity,
                            size: selectedSize,
                            color: selectedColor,
                          );
                        },
                        height: AppDimensions.responsiveValue(
                          context: context,
                          mobile: AppDimensions.buttonHeightL,
                          tablet: 60,
                          desktop: 65,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        );
      }),
    );
  }
}
