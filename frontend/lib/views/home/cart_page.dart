import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../app/controllers/cart_controller.dart';
import '../../app/models/cart_model.dart';
import '../../theme/colors.dart';
import '../../theme/dimensions.dart';
import '../../theme/text_styles.dart';
import '../../widgets/common/custom_button.dart';
import 'product_detail_page.dart';
import '../order/checkout_page.dart';

class CartPage extends StatelessWidget {
  const CartPage({super.key});

  @override
  Widget build(BuildContext context) {
    final CartController controller = Get.find<CartController>();

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: Text("Shopping Cart", style: AppTextStyles.heading4),
        centerTitle: true,
        backgroundColor: Colors.white,
        foregroundColor: AppColors.primary,
        elevation: 0,
        actions: [
          Obx(() {
            if (!controller.hasItems) return const SizedBox.shrink();
            return Container(
              margin: const EdgeInsets.only(right: 8),
              child: IconButton(
                icon: const Icon(Icons.delete_outline_rounded),
                onPressed: controller.showClearCartDialog,
                tooltip: 'Clear cart',
              ),
            );
          }),
        ],
      ),
      body: RefreshIndicator(
        onRefresh: () => controller.fetchCart(),
        color: AppColors.primary,
        child: Obx(() {
          if (controller.isLoading.value && !controller.hasItems) {
            return const Center(
              child: CircularProgressIndicator(color: AppColors.primary),
            );
          }

          if (!controller.hasItems) {
            return _buildEmptyCart();
          }

          final cart = controller.cart.value!;

          return Column(
            children: [
              _buildItemsCount(controller),
              Expanded(
                child: ListView.builder(
                  padding: const EdgeInsets.symmetric(
                    horizontal: AppDimensions.paddingL,
                  ),
                  itemCount: cart.items.length,
                  itemBuilder: (context, index) {
                    final item = cart.items[index];
                    return _buildCartItemCard(controller, item, index);
                  },
                ),
              ),
              _buildCheckoutSection(controller),
            ],
          );
        }),
      ),
    );
  }

  Widget _buildItemsCount(CartController controller) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppDimensions.paddingXL,
        vertical: AppDimensions.paddingM,
      ),
      alignment: Alignment.centerLeft,
      child: Obx(
        () => Text(
          controller.getItemCountText(),
          style: AppTextStyles.bodyMedium.copyWith(
            fontWeight: FontWeight.w500,
            color: Colors.grey[600],
          ),
        ),
      ),
    );
  }

  Widget _buildEmptyCart() {
    return Center(
      child: SingleChildScrollView(
        physics: const AlwaysScrollableScrollPhysics(),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 120,
              height: 120,
              decoration: BoxDecoration(
                color: Colors.grey[200],
                shape: BoxShape.circle,
              ),
              child: Icon(
                Icons.shopping_cart_outlined,
                size: 60,
                color: AppColors.primary,
              ),
            ),
            const SizedBox(height: 24),
            Text('Your cart is empty', style: AppTextStyles.heading3),
            const SizedBox(height: 8),
            Text(
              'Looks like you haven\'t added\nanything to your cart yet',
              textAlign: TextAlign.center,
              style: AppTextStyles.bodyMedium.copyWith(
                color: Colors.grey,
                height: 1.5,
              ),
            ),
            const SizedBox(height: 24),
            CustomButton(
              text: 'Continue Shopping',
              onPressed: () => Get.back(),
              height: AppDimensions.buttonHeight,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCartItemCard(
    CartController controller,
    CartItem item,
    int index,
  ) {
    return Container(
      margin: const EdgeInsets.only(bottom: AppDimensions.paddingL),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(AppDimensions.radiusL),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.03),
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        children: [
          _buildProductRow(controller, item, index),
          const Divider(height: 1, thickness: 1, color: Colors.grey),
          _buildQuantityControls(controller, item),
        ],
      ),
    );
  }

  Widget _buildProductRow(CartController controller, CartItem item, int index) {
    return Padding(
      padding: const EdgeInsets.all(AppDimensions.paddingM),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          GestureDetector(
            onTap: () =>
                Get.to(() => ProductDetailPage(productId: item.product.id)),
            child: controller.buildProductImage(item),
          ),
          const SizedBox(width: AppDimensions.paddingM),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                GestureDetector(
                  onTap: () => Get.to(
                    () => ProductDetailPage(productId: item.product.id),
                  ),
                  child: Text(
                    item.product.name,
                    style: AppTextStyles.bodyLarge.copyWith(
                      fontWeight: FontWeight.w600,
                      fontSize: 16,
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                const SizedBox(height: 4),
                Wrap(
                  spacing: 8,
                  children: [
                    if (item.size > 0)
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: AppDimensions.paddingS,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.grey[100],
                          borderRadius: BorderRadius.circular(6),
                        ),
                        child: Text(
                          'Size: ${item.size}',
                          style: AppTextStyles.bodySmall.copyWith(
                            color: Colors.grey[700],
                          ),
                        ),
                      ),
                    if (item.color.isNotEmpty)
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: AppDimensions.paddingS,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.grey[100],
                          borderRadius: BorderRadius.circular(6),
                        ),
                        child: Text(
                          'Color: ${item.color}',
                          style: AppTextStyles.bodySmall.copyWith(
                            color: Colors.grey[700],
                          ),
                        ),
                      ),
                  ],
                ),
              ],
            ),
          ),
          Obx(
            () => Container(
              padding: const EdgeInsets.symmetric(
                horizontal: AppDimensions.paddingS,
                vertical: 4,
              ),
              decoration: BoxDecoration(
                color: AppColors.primary.withOpacity(0.1),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Text(
                '\$${controller.getItemTotalPrice(item, index).toStringAsFixed(2)}',
                style: AppTextStyles.bodyLarge.copyWith(
                  fontWeight: FontWeight.bold,
                  color: AppColors.primary,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildQuantityControls(CartController controller, CartItem item) {
    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: AppDimensions.paddingM,
        vertical: AppDimensions.paddingS,
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Container(
            decoration: BoxDecoration(
              color: Colors.grey[100],
              borderRadius: BorderRadius.circular(20),
            ),
            child: Row(
              children: [
                _buildQuantityButton(
                  icon: Icons.remove_rounded,
                  onTap: item.quantity > 1
                      ? () => controller.updateQuantity(
                          item.product.id,
                          item.quantity - 1,
                          size: item.size,
                          color: item.color,
                        )
                      : null,
                  color: item.quantity > 1 ? AppColors.primary : Colors.grey,
                ),
                Container(
                  width: 40,
                  height: 36,
                  alignment: Alignment.center,
                  child: Text(
                    item.quantity.toString(),
                    style: AppTextStyles.bodyLarge.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
                _buildQuantityButton(
                  icon: Icons.add_rounded,
                  onTap: () => controller.updateQuantity(
                    item.product.id,
                    item.quantity + 1,
                    size: item.size,
                    color: item.color,
                  ),
                  color: AppColors.primary,
                ),
              ],
            ),
          ),
          Material(
            color: Colors.transparent,
            child: InkWell(
              onTap: () => controller.showDeleteItemDialog(item),
              borderRadius: BorderRadius.circular(8),
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: AppDimensions.paddingM,
                  vertical: AppDimensions.paddingS,
                ),
                child: Row(
                  children: [
                    Icon(
                      Icons.delete_outline_rounded,
                      size: 18,
                      color: Colors.red[400],
                    ),
                    const SizedBox(width: 4),
                    Text(
                      'Remove',
                      style: AppTextStyles.bodySmall.copyWith(
                        color: Colors.red[400],
                        fontWeight: FontWeight.w500,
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

  Widget _buildQuantityButton({
    required IconData icon,
    required VoidCallback? onTap,
    required Color color,
  }) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(20),
        child: Container(
          width: 36,
          height: 36,
          alignment: Alignment.center,
          child: Icon(icon, size: 18, color: color),
        ),
      ),
    );
  }

  Widget _buildCheckoutSection(CartController controller) {
    return Obx(() {
      final cart = controller.cart.value;
      if (cart == null) return const SizedBox.shrink();

      double subtotal = cart.totalAmount;
      double shippingCost = subtotal > 100 ? 0 : 9.99;
      double tax = subtotal * 0.08;
      double total = subtotal + shippingCost + tax;

      return Container(
        padding: const EdgeInsets.all(AppDimensions.paddingXL),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 10,
              offset: const Offset(0, -4),
            ),
          ],
        ),
        child: SafeArea(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              _buildPriceRow('Subtotal', '\$${subtotal.toStringAsFixed(2)}'),
              const SizedBox(height: 8),
              _buildPriceRow(
                'Shipping',
                shippingCost == 0
                    ? 'FREE'
                    : '\$${shippingCost.toStringAsFixed(2)}',
                valueColor: shippingCost == 0 ? AppColors.success : null,
              ),
              const SizedBox(height: 8),
              _buildPriceRow('Estimated Tax', '\$${tax.toStringAsFixed(2)}'),
              const Divider(height: 24, thickness: 1),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text('Total', style: AppTextStyles.heading4),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Text(
                        '\$${total.toStringAsFixed(2)}',
                        style: AppTextStyles.heading3.copyWith(
                          color: AppColors.primary,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        'Including all taxes',
                        style: AppTextStyles.bodySmall.copyWith(
                          color: Colors.grey,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
              const SizedBox(height: 20),
              CustomButton(
                text: "Proceed to Checkout",
                onPressed: () => Get.to(() => const CheckoutPage()),
                height: 54,
              ),
            ],
          ),
        ),
      );
    });
  }

  Widget _buildPriceRow(String label, String value, {Color? valueColor}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: AppTextStyles.bodyMedium.copyWith(color: Colors.grey),
        ),
        Text(
          value,
          style: AppTextStyles.bodyMedium.copyWith(
            fontWeight: FontWeight.w600,
            color: valueColor ?? Colors.black87,
          ),
        ),
      ],
    );
  }
}
