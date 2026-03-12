import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import '../../app/controllers/order_controller.dart';
import '../../app/models/order_model.dart';
import '../../app/models/cart_model.dart';
import '../../theme/colors.dart';
import '../../theme/dimensions.dart';
import '../../theme/text_styles.dart';
import '../../widgets/common/custom_button.dart';

class OrderDetailPage extends StatefulWidget {
  final String orderId;
  const OrderDetailPage({super.key, required this.orderId});

  @override
  State<OrderDetailPage> createState() => _OrderDetailPageState();
}

class _OrderDetailPageState extends State<OrderDetailPage> {
  final OrderController orderController = Get.find<OrderController>();

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      orderController.fetchOrderById(widget.orderId);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: Text(
          "Order Details",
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
        leading: IconButton(
          icon: Icon(
            Icons.arrow_back_rounded,
            size: AppDimensions.responsiveValue(
              context: context,
              mobile: AppDimensions.iconM,
              tablet: AppDimensions.iconL,
              desktop: 28,
            ),
          ),
          onPressed: () => Get.back(),
        ),
      ),
      body: RefreshIndicator(
        onRefresh: () => orderController.fetchOrderById(widget.orderId),
        color: AppColors.primary,
        child: Obx(() {
          if (orderController.isLoading.value) {
            return const Center(
              child: CircularProgressIndicator(color: AppColors.primary),
            );
          }

          final order = orderController.selectedOrder.value;
          if (order == null) return _buildErrorState(context);

          return SingleChildScrollView(
            padding: AppDimensions.screenPadding(context),
            child: Column(
              children: [
                _buildOrderTimeline(context, order),
                SizedBox(
                  height: AppDimensions.responsiveValue(
                    context: context,
                    mobile: AppDimensions.paddingL,
                    tablet: AppDimensions.paddingXL,
                    desktop: AppDimensions.paddingXXL,
                  ),
                ),
                _buildInfoCard(
                  context,
                  'Order ID',
                  orderController.formatOrderId(order.id),
                ),
                _buildInfoCard(
                  context,
                  'Order Status',
                  orderController.getStatusLabel(order.orderStatus),
                  color: orderController.getStatusColor(order.orderStatus),
                ),
                _buildInfoCard(
                  context,
                  'Payment Status',
                  order.paymentStatus,
                  color: order.isPaid ? AppColors.success : AppColors.warning,
                ),
                SizedBox(
                  height: AppDimensions.responsiveValue(
                    context: context,
                    mobile: AppDimensions.paddingL,
                    tablet: AppDimensions.paddingXL,
                    desktop: AppDimensions.paddingXXL,
                  ),
                ),
                _buildItemsHeader(context),
                SizedBox(
                  height: AppDimensions.responsiveValue(
                    context: context,
                    mobile: AppDimensions.paddingS,
                    tablet: AppDimensions.paddingM,
                    desktop: AppDimensions.paddingL,
                  ),
                ),
                ...order.items.map((item) => _buildOrderItem(context, item)),
                const Divider(height: AppDimensions.paddingXL),
                _buildTotalAmount(context, order),
                SizedBox(
                  height: AppDimensions.responsiveValue(
                    context: context,
                    mobile: AppDimensions.paddingL,
                    tablet: AppDimensions.paddingXL,
                    desktop: AppDimensions.paddingXXL,
                  ),
                ),
                _buildOrderDate(context, order),
              ],
            ),
          );
        }),
      ),
    );
  }

  Widget _buildErrorState(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.error_outline_rounded,
            size: AppDimensions.responsiveValue(
              context: context,
              mobile: 64,
              tablet: 80,
              desktop: 100,
            ),
            color: Colors.grey[400],
          ),
          SizedBox(
            height: AppDimensions.responsiveValue(
              context: context,
              mobile: AppDimensions.paddingL,
              tablet: AppDimensions.paddingXL,
              desktop: AppDimensions.paddingXXL,
            ),
          ),
          Text(
            'Order not found',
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
            'The order you\'re looking for doesn\'t exist',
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
            text: 'Go Back',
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
    );
  }

  Widget _buildOrderTimeline(BuildContext context, OrderModel order) {
    return Container(
      padding: EdgeInsets.all(
        AppDimensions.responsiveValue(
          context: context,
          mobile: AppDimensions.paddingL,
          tablet: AppDimensions.paddingXL,
          desktop: AppDimensions.paddingXXL,
        ),
      ),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(AppDimensions.radiusM),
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
          _buildSectionHeader(context, Icons.timeline_rounded, 'Order Status'),
          SizedBox(
            height: AppDimensions.responsiveValue(
              context: context,
              mobile: AppDimensions.paddingL,
              tablet: AppDimensions.paddingXL,
              desktop: AppDimensions.paddingXXL,
            ),
          ),
          Row(
            children: [
              _buildTimelineStep(
                context,
                'Processing',
                orderController.isStatusCompleted(
                  order.orderStatus,
                  'processing',
                ),
                orderController.isCurrentStatus(
                  order.orderStatus,
                  'processing',
                ),
              ),
              Expanded(child: Container(height: 2, color: Colors.grey[300])),
              _buildTimelineStep(
                context,
                'Shipped',
                orderController.isStatusCompleted(order.orderStatus, 'shipped'),
                orderController.isCurrentStatus(order.orderStatus, 'shipped'),
              ),
              Expanded(child: Container(height: 2, color: Colors.grey[300])),
              _buildTimelineStep(
                context,
                'Delivered',
                orderController.isStatusCompleted(
                  order.orderStatus,
                  'delivered',
                ),
                orderController.isCurrentStatus(order.orderStatus, 'delivered'),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildSectionHeader(
    BuildContext context,
    IconData icon,
    String title,
  ) {
    return Row(
      children: [
        Container(
          padding: EdgeInsets.all(
            AppDimensions.responsiveValue(
              context: context,
              mobile: AppDimensions.paddingS,
              tablet: AppDimensions.paddingM,
              desktop: AppDimensions.paddingL,
            ),
          ),
          decoration: BoxDecoration(
            color: AppColors.primary.withOpacity(0.1),
            borderRadius: BorderRadius.circular(AppDimensions.radiusS),
          ),
          child: Icon(
            icon,
            size: AppDimensions.responsiveValue(
              context: context,
              mobile: AppDimensions.iconS,
              tablet: AppDimensions.iconM,
              desktop: AppDimensions.iconL,
            ),
            color: AppColors.primary,
          ),
        ),
        const SizedBox(width: AppDimensions.paddingS),
        Text(
          title,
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
      ],
    );
  }

  Widget _buildTimelineStep(
    BuildContext context,
    String label,
    bool completed,
    bool isCurrent,
  ) {
    return Column(
      children: [
        Container(
          width: AppDimensions.responsiveValue(
            context: context,
            mobile: 24,
            tablet: 28,
            desktop: 32,
          ),
          height: AppDimensions.responsiveValue(
            context: context,
            mobile: 24,
            tablet: 28,
            desktop: 32,
          ),
          decoration: BoxDecoration(
            color: completed ? AppColors.primary : Colors.grey[300],
            shape: BoxShape.circle,
          ),
          child: completed
              ? Icon(
                  Icons.check,
                  size: AppDimensions.responsiveValue(
                    context: context,
                    mobile: 14,
                    tablet: 16,
                    desktop: 18,
                  ),
                  color: Colors.white,
                )
              : null,
        ),
        const SizedBox(height: 4),
        Text(
          label,
          style: AppTextStyles.bodySmall.copyWith(
            fontWeight: isCurrent ? FontWeight.w600 : FontWeight.normal,
            color: isCurrent ? AppColors.primary : Colors.grey,
            fontSize: AppDimensions.responsiveValue(
              context: context,
              mobile: AppDimensions.fontS,
              tablet: AppDimensions.fontM,
              desktop: AppDimensions.fontL,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildInfoCard(
    BuildContext context,
    String title,
    String value, {
    Color? color,
  }) {
    return Container(
      margin: EdgeInsets.only(
        bottom: AppDimensions.responsiveValue(
          context: context,
          mobile: AppDimensions.paddingS,
          tablet: AppDimensions.paddingM,
          desktop: AppDimensions.paddingL,
        ),
      ),
      padding: EdgeInsets.all(
        AppDimensions.responsiveValue(
          context: context,
          mobile: AppDimensions.paddingM,
          tablet: AppDimensions.paddingL,
          desktop: AppDimensions.paddingXL,
        ),
      ),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(AppDimensions.radiusM),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.02),
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            title,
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
          Text(
            value,
            style: AppTextStyles.bodyMedium.copyWith(
              fontWeight: FontWeight.w600,
              color: color ?? Colors.black87,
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
    );
  }

  Widget _buildItemsHeader(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(
        vertical: AppDimensions.responsiveValue(
          context: context,
          mobile: AppDimensions.paddingS,
          tablet: AppDimensions.paddingM,
          desktop: AppDimensions.paddingL,
        ),
      ),
      child: Row(
        children: [
          Container(
            padding: EdgeInsets.all(
              AppDimensions.responsiveValue(
                context: context,
                mobile: AppDimensions.paddingS,
                tablet: AppDimensions.paddingM,
                desktop: AppDimensions.paddingL,
              ),
            ),
            decoration: BoxDecoration(
              color: AppColors.primary.withOpacity(0.1),
              borderRadius: BorderRadius.circular(AppDimensions.radiusS),
            ),
            child: Icon(
              Icons.shopping_bag_rounded,
              size: AppDimensions.responsiveValue(
                context: context,
                mobile: 20,
                tablet: 24,
                desktop: 28,
              ),
              color: AppColors.primary,
            ),
          ),
          const SizedBox(width: AppDimensions.paddingM),
          Text(
            'Items',
            style: AppTextStyles.heading4.copyWith(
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
    );
  }

  Widget _buildOrderItem(BuildContext context, CartItem item) {
    return Container(
      margin: EdgeInsets.only(
        bottom: AppDimensions.responsiveValue(
          context: context,
          mobile: AppDimensions.paddingS,
          tablet: AppDimensions.paddingM,
          desktop: AppDimensions.paddingL,
        ),
      ),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(AppDimensions.radiusM),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.02),
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Padding(
        padding: EdgeInsets.all(
          AppDimensions.responsiveValue(
            context: context,
            mobile: AppDimensions.paddingM,
            tablet: AppDimensions.paddingL,
            desktop: AppDimensions.paddingXL,
          ),
        ),
        child: Row(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(AppDimensions.radiusS),
              child: Container(
                width: AppDimensions.responsiveValue(
                  context: context,
                  mobile: 60,
                  tablet: 70,
                  desktop: 80,
                ),
                height: AppDimensions.responsiveValue(
                  context: context,
                  mobile: 60,
                  tablet: 70,
                  desktop: 80,
                ),
                color: Colors.grey[100],
                child: orderController.buildProductImage(item),
              ),
            ),
            const SizedBox(width: AppDimensions.paddingM),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    item.product.name.isNotEmpty
                        ? item.product.name
                        : 'Product',
                    style: AppTextStyles.bodyLarge.copyWith(
                      fontWeight: FontWeight.w600,
                      fontSize: AppDimensions.responsiveValue(
                        context: context,
                        mobile: AppDimensions.fontM,
                        tablet: AppDimensions.fontL,
                        desktop: AppDimensions.fontXL,
                      ),
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 4),
                  Wrap(
                    spacing: 8,
                    children: [
                      if (item.size > 0)
                        Text(
                          'Size: ${item.size}',
                          style: AppTextStyles.bodySmall.copyWith(
                            fontSize: AppDimensions.responsiveValue(
                              context: context,
                              mobile: 10,
                              tablet: 11,
                              desktop: 12,
                            ),
                          ),
                        ),
                      Text(
                        'Qty: ${item.quantity}',
                        style: AppTextStyles.bodySmall.copyWith(
                          fontSize: AppDimensions.responsiveValue(
                            context: context,
                            mobile: 10,
                            tablet: 11,
                            desktop: 12,
                          ),
                        ),
                      ),
                      if (item.color.isNotEmpty)
                        Text(
                          item.color,
                          style: AppTextStyles.bodySmall.copyWith(
                            fontSize: AppDimensions.responsiveValue(
                              context: context,
                              mobile: 10,
                              tablet: 11,
                              desktop: 12,
                            ),
                          ),
                        ),
                    ],
                  ),
                ],
              ),
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(
                  '\$${(item.price * item.quantity).toStringAsFixed(2)}',
                  style: AppTextStyles.bodyLarge.copyWith(
                    fontWeight: FontWeight.bold,
                    color: AppColors.primary,
                    fontSize: AppDimensions.responsiveValue(
                      context: context,
                      mobile: AppDimensions.fontM,
                      tablet: AppDimensions.fontL,
                      desktop: AppDimensions.fontXL,
                    ),
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  '\$${item.price.toStringAsFixed(2)} each',
                  style: AppTextStyles.bodySmall.copyWith(
                    color: Colors.grey[500],
                    fontSize: AppDimensions.responsiveValue(
                      context: context,
                      mobile: 10,
                      tablet: 11,
                      desktop: 12,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTotalAmount(BuildContext context, OrderModel order) {
    return Container(
      padding: EdgeInsets.all(
        AppDimensions.responsiveValue(
          context: context,
          mobile: AppDimensions.paddingL,
          tablet: AppDimensions.paddingXL,
          desktop: AppDimensions.paddingXXL,
        ),
      ),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(AppDimensions.radiusM),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.03),
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            'Total Amount',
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
    );
  }

  Widget _buildOrderDate(BuildContext context, OrderModel order) {
    return Container(
      padding: EdgeInsets.all(
        AppDimensions.responsiveValue(
          context: context,
          mobile: AppDimensions.paddingL,
          tablet: AppDimensions.paddingXL,
          desktop: AppDimensions.paddingXXL,
        ),
      ),
      decoration: BoxDecoration(
        color: Colors.grey[50],
        borderRadius: BorderRadius.circular(AppDimensions.radiusM),
      ),
      child: Row(
        children: [
          Icon(
            Icons.calendar_today_rounded,
            size: AppDimensions.responsiveValue(
              context: context,
              mobile: AppDimensions.iconS,
              tablet: AppDimensions.iconM,
              desktop: AppDimensions.iconL,
            ),
            color: Colors.grey[600],
          ),
          const SizedBox(width: AppDimensions.paddingS),
          Expanded(
            child: Text(
              'Placed on: ${DateFormat.yMMMd().add_jm().format(order.createdAt)}',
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
          ),
        ],
      ),
    );
  }
}
