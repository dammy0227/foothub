import 'package:get/get.dart';
import 'package:flutter/material.dart';
import '../models/order_model.dart';
import '../models/cart_model.dart';
import '../models/user_model.dart';
import '../services/order_service.dart';
import 'cart_controller.dart';
import 'auth_controller.dart';

class OrderController extends GetxController {
  final OrderService _orderService = OrderService();

  RxList<OrderModel> myOrders = <OrderModel>[].obs;
  Rxn<OrderModel> selectedOrder = Rxn<OrderModel>();
  RxBool isLoading = false.obs;
  RxString errorMessage = ''.obs;

  final Map<String, Rx<String>> checkoutForm = {
    'fullName': Rx<String>(''),
    'email': Rx<String>(''),
    'phone': Rx<String>(''),
    'address': Rx<String>(''),
    'apartment': Rx<String>(''),
    'city': Rx<String>(''),
    'postalCode': Rx<String>(''),
    'country': Rx<String>('United States'),
    'paymentMethod': Rx<String>('Stripe'),
  };

  final RxBool saveAddress = true.obs;

  // Countries list
  final List<String> countries = [
    'United States',
    'Canada',
    'United Kingdom',
    'Australia',
    'Germany',
    'France',
    'Japan',
    'Nigeria',
    'South Africa',
    'Kenya',
  ];

  // Calculated properties
  double get subtotal =>
      Get.find<CartController>().cart.value?.totalAmount ?? 0;
  double get shippingCost => subtotal > 100 ? 0 : 9.99;
  double get tax => subtotal * 0.08;
  double get total => subtotal + shippingCost + tax;

  @override
  void onInit() {
    super.onInit();
    // Listen to auth changes
    ever(Get.find<AuthController>().currentUser, _handleUserChange);
  }

  void _handleUserChange(UserModel? user) {
    if (user == null) {
      clearOrders();
    } else {
      safeFetchMyOrders();
    }
  }

  void clearOrders() {
    myOrders.clear();
    selectedOrder.value = null;
    errorMessage.value = '';
  }

  List<OrderModel> _parseOrders(dynamic response) {
    if (response is Map<String, dynamic> && response.containsKey('orders')) {
      final orders = response['orders'] as List;
      return orders.map((o) => OrderModel.fromJson(o)).toList();
    } else if (response is List) {
      return response.map((o) => OrderModel.fromJson(o)).toList();
    }
    return [];
  }

  OrderModel? _parseSingleOrder(dynamic response) {
    if (response is Map<String, dynamic> && response.containsKey('order')) {
      return OrderModel.fromJson(response['order']);
    }
    return null;
  }

  Future<void> safeFetchMyOrders() async {
    if (!Get.find<AuthController>().isLoggedIn.value) return;
    await fetchMyOrders(showSnackbar: false);
  }

  Future<void> fetchMyOrders({bool showSnackbar = true}) async {
    try {
      isLoading.value = true;
      errorMessage.value = '';
      final response = await _orderService.getMyOrders();
      myOrders.value = _parseOrders(response);
    } catch (e) {
      errorMessage.value = e.toString();
      if (showSnackbar) {
        Get.snackbar(
          'Error',
          'Failed to load orders',
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: Colors.red,
          colorText: Colors.white,
        );
      }
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> fetchOrderById(String id) async {
    try {
      isLoading.value = true;
      errorMessage.value = '';
      final response = await _orderService.getOrderById(id);
      selectedOrder.value = _parseSingleOrder(response);
    } catch (e) {
      errorMessage.value = e.toString();
      Get.snackbar(
        'Error',
        'Failed to load order',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
    } finally {
      isLoading.value = false;
    }
  }

  bool validateCheckoutForm() {
    if (checkoutForm['fullName']!.value.isEmpty ||
        checkoutForm['email']!.value.isEmpty ||
        checkoutForm['phone']!.value.isEmpty ||
        checkoutForm['address']!.value.isEmpty ||
        checkoutForm['city']!.value.isEmpty ||
        checkoutForm['postalCode']!.value.isEmpty) {
      Get.snackbar(
        'Error',
        'Please fill all required fields',
        backgroundColor: Colors.red,
        colorText: Colors.white,
        snackPosition: SnackPosition.BOTTOM,
      );
      return false;
    }

    if (!GetUtils.isEmail(checkoutForm['email']!.value)) {
      Get.snackbar(
        'Error',
        'Please enter a valid email address',
        backgroundColor: Colors.red,
        colorText: Colors.white,
        snackPosition: SnackPosition.BOTTOM,
      );
      return false;
    }

    return true;
  }

  Future<bool> placeOrder() async {
    if (!validateCheckoutForm()) return false;

    try {
      isLoading.value = true;
      errorMessage.value = '';

      final shippingAddress = {
        'fullName': checkoutForm['fullName']!.value,
        'email': checkoutForm['email']!.value,
        'phone': checkoutForm['phone']!.value,
        'address': checkoutForm['address']!.value,
        'apartment': checkoutForm['apartment']!.value,
        'city': checkoutForm['city']!.value,
        'postalCode': checkoutForm['postalCode']!.value,
        'country': checkoutForm['country']!.value,
      };

      final orderData = {
        'shippingAddress': shippingAddress,
        'paymentMethod': checkoutForm['paymentMethod']!.value,
        'saveAddressForFuture': saveAddress.value,
      };

      final response = await _orderService.createOrder(orderData);

      if (response is Map<String, dynamic>) {
        if (response['success'] == true || response.containsKey('order')) {
          selectedOrder.value = _parseSingleOrder(response);

          // Clear cart after successful order
          await Get.find<CartController>().clearCart();

          Get.snackbar(
            'Success',
            response['message'] ?? 'Order placed successfully',
            snackPosition: SnackPosition.BOTTOM,
            backgroundColor: Colors.green,
            colorText: Colors.white,
            duration: const Duration(seconds: 3),
          );

          return true;
        } else {
          errorMessage.value = response['message'] ?? 'Failed to create order';
          throw Exception(errorMessage.value);
        }
      } else {
        throw Exception('Unexpected response format');
      }
    } catch (e) {
      errorMessage.value = e.toString();
      Get.snackbar(
        'Error',
        'Failed to place order',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
      return false;
    } finally {
      isLoading.value = false;
    }
  }

  String formatOrderId(String id) {
    if (id.length >= 8) {
      return '#${id.substring(id.length - 8)}';
    }
    return '#$id';
  }

  Color getStatusColor(String status) {
    switch (status.toLowerCase()) {
      case 'processing':
        return Colors.orange;
      case 'shipped':
        return Colors.blue;
      case 'delivered':
        return Colors.green;
      case 'cancelled':
        return Colors.red;
      default:
        return Colors.grey;
    }
  }

  String getStatusLabel(String status) {
    switch (status.toLowerCase()) {
      case 'processing':
        return 'Processing';
      case 'shipped':
        return 'Shipped';
      case 'delivered':
        return 'Delivered';
      case 'cancelled':
        return 'Cancelled';
      default:
        return status;
    }
  }

  Widget buildProductImage(CartItem item, {double size = 60}) {
    if (item.product.images.isNotEmpty && item.product.images[0].isNotEmpty) {
      return Image.network(
        item.product.images[0],
        fit: BoxFit.cover,
        errorBuilder: (_, _, _) => _buildPlaceholder(item, size),
        loadingBuilder: (context, child, loadingProgress) {
          if (loadingProgress == null) return child;
          return Container(
            color: Colors.grey[100],
            child: Center(
              child: SizedBox(
                width: size * 0.3,
                height: size * 0.3,
                child: CircularProgressIndicator(
                  strokeWidth: 2,
                  value: loadingProgress.expectedTotalBytes != null
                      ? loadingProgress.cumulativeBytesLoaded /
                            loadingProgress.expectedTotalBytes!
                      : null,
                  color: const Color(0xFF2A4BA0),
                ),
              ),
            ),
          );
        },
      );
    } else {
      return _buildPlaceholder(item, size);
    }
  }

  Widget _buildPlaceholder(CartItem item, double size) {
    return Container(
      color: Colors.grey[200],
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.shopping_bag_rounded,
              size: size * 0.3,
              color: Colors.grey[400],
            ),
            const SizedBox(height: 2),
            Text(
              item.product.name.isNotEmpty
                  ? item.product.name[0].toUpperCase()
                  : 'P',
              style: TextStyle(
                fontSize: size * 0.15,
                fontWeight: FontWeight.bold,
                color: Colors.grey[500],
              ),
            ),
          ],
        ),
      ),
    );
  }

  bool isStatusCompleted(String currentStatus, String targetStatus) {
    const statusOrder = ['processing', 'shipped', 'delivered'];
    final currentIndex = statusOrder.indexOf(currentStatus.toLowerCase());
    final targetIndex = statusOrder.indexOf(targetStatus);
    return currentIndex >= targetIndex;
  }

  bool isCurrentStatus(String currentStatus, String targetStatus) {
    return currentStatus.toLowerCase() == targetStatus.toLowerCase();
  }
}
