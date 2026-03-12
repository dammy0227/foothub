import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import '../../app/controllers/order_controller.dart';
import '../../app/controllers/auth_controller.dart';
import '../../app/models/order_model.dart';
import '../../theme/colors.dart';
import '../../theme/dimensions.dart';
import '../../theme/text_styles.dart';
import '../../widgets/common/custom_button.dart';
import 'order_detail_page.dart';

class OrderHistoryPage extends StatefulWidget {
  const OrderHistoryPage({super.key});

  @override
  State<OrderHistoryPage> createState() => _OrderHistoryPageState();
}

class _OrderHistoryPageState extends State<OrderHistoryPage> {
  final OrderController orderController = Get.find<OrderController>();
  final AuthController authController = Get.find<AuthController>();

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (authController.isLoggedIn.value) {
        orderController.fetchMyOrders();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: Text(
          "My Orders",
          style: AppTextStyles.heading4.copyWith(
            fontSize: AppDimensions.responsiveValue(
              context: context,
              mobile: AppDimensions.fontXL,
              tablet: AppDimensions.fontXXL,
              desktop: 24,
            ),
          ),
        ),
        centerTitle: true,
        backgroundColor: Colors.white,
        foregroundColor: AppColors.primary,
        elevation: 0,
      ),
      body: RefreshIndicator(
        onRefresh: () => orderController.fetchMyOrders(),
        color: AppColors.primary,
        child: Obx(() {
          if (orderController.isLoading.value &&
              orderController.myOrders.isEmpty) {
            return const Center(
              child: CircularProgressIndicator(color: AppColors.primary),
            );
          }

          if (orderController.myOrders.isEmpty)
            return _buildEmptyOrders(context);

          return ListView.builder(
            padding: EdgeInsets.all(
              AppDimensions.responsiveValue(
                context: context,
                mobile: AppDimensions.paddingL,
                tablet: AppDimensions.paddingXL,
                desktop: AppDimensions.paddingXXL,
              ),
            ),
            itemCount: orderController.myOrders.length,
            itemBuilder: (context, index) =>
                _buildOrderCard(context, orderController.myOrders[index]),
          );
        }),
      ),
    );
  }

  Widget _buildEmptyOrders(BuildContext context) {
    return Center(
      child: SingleChildScrollView(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: AppDimensions.responsiveValue(
                context: context,
                mobile: 120,
                tablet: 150,
                desktop: 180,
              ),
              height: AppDimensions.responsiveValue(
                context: context,
                mobile: 120,
                tablet: 150,
                desktop: 180,
              ),
              decoration: BoxDecoration(
                color: Colors.grey[200],
                shape: BoxShape.circle,
              ),
              child: Icon(
                Icons.inbox_rounded,
                size: AppDimensions.responsiveValue(
                  context: context,
                  mobile: 60,
                  tablet: 75,
                  desktop: 90,
                ),
                color: AppColors.primary,
              ),
            ),
            SizedBox(
              height: AppDimensions.responsiveValue(
                context: context,
                mobile: AppDimensions.paddingXL,
                tablet: AppDimensions.paddingXXL,
                desktop: 32,
              ),
            ),
            Text(
              'No orders yet',
              style: AppTextStyles.heading3.copyWith(
                fontSize: AppDimensions.responsiveValue(
                  context: context,
                  mobile: AppDimensions.fontXL,
                  tablet: AppDimensions.fontXXL,
                  desktop: 24,
                ),
              ),
            ),
            SizedBox(
              height: AppDimensions.responsiveValue(
                context: context,
                mobile: AppDimensions.paddingS,
                tablet: AppDimensions.paddingM,
                desktop: AppDimensions.paddingL,
              ),
            ),
            Text(
              'Start shopping to place your first order',
              style: AppTextStyles.bodyMedium.copyWith(
                color: Colors.grey[600],
                fontSize: AppDimensions.responsiveValue(
                  context: context,
                  mobile: AppDimensions.fontM,
                  tablet: AppDimensions.fontL,
                  desktop: AppDimensions.fontXL,
                ),
              ),
            ),
            SizedBox(
              height: AppDimensions.responsiveValue(
                context: context,
                mobile: AppDimensions.paddingXL,
                tablet: AppDimensions.paddingXXL,
                desktop: 32,
              ),
            ),
            CustomButton(
              text: 'Continue Shopping',
              onPressed: () => Get.back(),
              height: AppDimensions.responsiveValue(
                context: context,
                mobile: AppDimensions.buttonHeight,
                tablet: 55,
                desktop: 60,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildOrderCard(BuildContext context, OrderModel order) {
    return Container(
      margin: EdgeInsets.only(
        bottom: AppDimensions.responsiveValue(
          context: context,
          mobile: AppDimensions.paddingL,
          tablet: AppDimensions.paddingXL,
          desktop: AppDimensions.paddingXXL,
        ),
      ),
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
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: () => Get.to(() => OrderDetailPage(orderId: order.id)),
          borderRadius: BorderRadius.circular(AppDimensions.radiusL),
          child: Padding(
            padding: EdgeInsets.all(
              AppDimensions.responsiveValue(
                context: context,
                mobile: AppDimensions.paddingL,
                tablet: AppDimensions.paddingXL,
                desktop: AppDimensions.paddingXXL,
              ),
            ),
            child: Column(
              children: [
                _buildOrderHeader(context, order),
                SizedBox(
                  height: AppDimensions.responsiveValue(
                    context: context,
                    mobile: AppDimensions.paddingL,
                    tablet: AppDimensions.paddingXL,
                    desktop: AppDimensions.paddingXXL,
                  ),
                ),
                _buildItemsPreview(context, order),
                if (order.items.length > 3)
                  _buildMoreItemsIndicator(context, order),
                const Divider(height: AppDimensions.paddingXL),
                _buildOrderFooter(context, order),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildOrderHeader(BuildContext context, OrderModel order) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Order #${order.id.substring(order.id.length - 8)}',
                style: AppTextStyles.bodyLarge.copyWith(
                  fontWeight: FontWeight.w600,
                  fontSize: AppDimensions.responsiveValue(
                    context: context,
                    mobile: 16,
                    tablet: 17,
                    desktop: 18,
                  ),
                ),
              ),
              const SizedBox(height: 4),
              Text(
                DateFormat('MMM dd, yyyy').format(order.createdAt),
                style: AppTextStyles.bodySmall.copyWith(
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
        ),
        _buildOrderStatusChip(context, order.orderStatus),
      ],
    );
  }

  Widget _buildItemsPreview(BuildContext context, OrderModel order) {
    return SizedBox(
      height: AppDimensions.responsiveValue(
        context: context,
        mobile: 50,
        tablet: 60,
        desktop: 70,
      ),
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: order.items.length > 3 ? 3 : order.items.length,
        separatorBuilder: (_, _) =>
            const SizedBox(width: AppDimensions.paddingS),
        itemBuilder: (context, index) {
          final item = order.items[index];
          return Container(
            width: AppDimensions.responsiveValue(
              context: context,
              mobile: 50,
              tablet: 60,
              desktop: 70,
            ),
            height: AppDimensions.responsiveValue(
              context: context,
              mobile: 50,
              tablet: 60,
              desktop: 70,
            ),
            decoration: BoxDecoration(
              color: Colors.grey[100],
              borderRadius: BorderRadius.circular(AppDimensions.radiusS),
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(AppDimensions.radiusS),
              child: orderController.buildProductImage(item, size: 50),
            ),
          );
        },
      ),
    );
  }

  Widget _buildMoreItemsIndicator(BuildContext context, OrderModel order) {
    return Padding(
      padding: EdgeInsets.only(
        top: AppDimensions.responsiveValue(
          context: context,
          mobile: AppDimensions.paddingS,
          tablet: AppDimensions.paddingM,
          desktop: AppDimensions.paddingL,
        ),
      ),
      child: Row(
        children: [
          Text(
            '+${order.items.length - 3} more items',
            style: AppTextStyles.bodySmall.copyWith(
              color: Colors.grey[500],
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
    );
  }

  Widget _buildOrderFooter(BuildContext context, OrderModel order) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Total Amount',
              style: AppTextStyles.bodySmall.copyWith(
                color: Colors.grey,
                fontSize: AppDimensions.responsiveValue(
                  context: context,
                  mobile: AppDimensions.fontS,
                  tablet: AppDimensions.fontM,
                  desktop: AppDimensions.fontL,
                ),
              ),
            ),
            const SizedBox(height: 2),
            Text(
              '\$${order.totalAmount.toStringAsFixed(2)}',
              style: AppTextStyles.heading4.copyWith(
                color: AppColors.primary,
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
          padding: EdgeInsets.symmetric(
            horizontal: AppDimensions.responsiveValue(
              context: context,
              mobile: AppDimensions.paddingM,
              tablet: AppDimensions.paddingL,
              desktop: AppDimensions.paddingXL,
            ),
            vertical: AppDimensions.responsiveValue(
              context: context,
              mobile: AppDimensions.paddingXS,
              tablet: 6,
              desktop: 8,
            ),
          ),
          decoration: BoxDecoration(
            color: AppColors.primary.withOpacity(0.1),
            borderRadius: BorderRadius.circular(AppDimensions.radiusXL),
          ),
          child: Row(
            children: [
              Text(
                'View Details',
                style: AppTextStyles.bodySmall.copyWith(
                  color: AppColors.primary,
                  fontWeight: FontWeight.w600,
                  fontSize: AppDimensions.responsiveValue(
                    context: context,
                    mobile: AppDimensions.fontS,
                    tablet: AppDimensions.fontM,
                    desktop: AppDimensions.fontL,
                  ),
                ),
              ),
              const SizedBox(width: 4),
              Icon(
                Icons.arrow_forward_rounded,
                size: AppDimensions.responsiveValue(
                  context: context,
                  mobile: 12,
                  tablet: 14,
                  desktop: 16,
                ),
                color: AppColors.primary,
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildOrderStatusChip(BuildContext context, String status) {
    final color = orderController.getStatusColor(status);
    final label = orderController.getStatusLabel(status);

    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: AppDimensions.responsiveValue(
          context: context,
          mobile: AppDimensions.paddingS,
          tablet: AppDimensions.paddingM,
          desktop: AppDimensions.paddingL,
        ),
        vertical: AppDimensions.responsiveValue(
          context: context,
          mobile: 5,
          tablet: 6,
          desktop: 8,
        ),
      ),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(AppDimensions.radiusXL),
        border: Border.all(color: color.withOpacity(0.3)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: AppDimensions.responsiveValue(
              context: context,
              mobile: 6,
              tablet: 7,
              desktop: 8,
            ),
            height: AppDimensions.responsiveValue(
              context: context,
              mobile: 6,
              tablet: 7,
              desktop: 8,
            ),
            decoration: BoxDecoration(color: color, shape: BoxShape.circle),
          ),
          const SizedBox(width: 4),
          Text(
            label,
            style: AppTextStyles.bodySmall.copyWith(
              fontWeight: FontWeight.w600,
              color: color,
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
    );
  }
}
