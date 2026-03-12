import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../models/cart_model.dart';
import '../services/cart_service.dart';

class CartController extends GetxController {
  final CartService _cartService = CartService();

  Rxn<CartModel> cart = Rxn<CartModel>();
  RxBool isLoading = false.obs;

  final List<int> allowedSizes = [40, 41, 42, 43, 44, 45];
  final List<String> allowedColors = ['red', 'black', 'blue', 'white'];

  @override
  void onInit() {
    super.onInit();
    fetchCart();
  }

  CartModel _emptyCart() {
    return CartModel(items: [], totalAmount: 0);
  }

  CartModel _parseCart(dynamic data) {
    if (data is Map<String, dynamic>) {
      if (data.containsKey('cart')) {
        return CartModel.fromJson(data['cart']);
      } else if (data.containsKey('data')) {
        return CartModel.fromJson(data['data']);
      } else if (data.containsKey('items') || data.containsKey('totalAmount')) {
        return CartModel.fromJson(data);
      }
    }
    return _emptyCart();
  }

  void _showSnackbar(String title, String message, {bool success = true}) {
    if (Get.isSnackbarOpen) {
      Get.closeAllSnackbars();
    }
    Get.snackbar(
      title,
      message,
      backgroundColor: success ? Colors.green : Colors.red,
      colorText: Colors.white,
      snackPosition: SnackPosition.BOTTOM,
      duration: const Duration(seconds: 2),
      margin: const EdgeInsets.all(16),
      borderRadius: 12,
    );
  }

  Future<void> fetchCart() async {
    try {
      isLoading.value = true;
      final data = await _cartService.getCart();
      cart.value = _parseCart(data);
    } catch (e) {
      cart.value = _emptyCart();
      _showSnackbar("Error", "Failed to load cart", success: false);
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> addToCart(
    String productId,
    int quantity, {
    required int size,
    required String color,
  }) async {
    if (!allowedSizes.contains(size)) {
      _showSnackbar("Error", "Invalid size selected", success: false);
      return;
    }
    if (!allowedColors.contains(color)) {
      _showSnackbar("Error", "Invalid color selected", success: false);
      return;
    }

    try {
      isLoading.value = true;

      final existingItem = cart.value?.items.firstWhereOrNull(
        (item) =>
            item.product.id == productId &&
            item.size == size &&
            item.color == color,
      );

      Map<String, dynamic> data;

      if (existingItem != null) {
        data = await _cartService.updateCartItem(
          productId,
          existingItem.quantity + quantity,
          size: size,
          color: color,
        );
      } else {
        data = await _cartService.addToCart(
          productId,
          quantity,
          size: size,
          color: color,
        );
      }

      cart.value = _parseCart(data);
      _showSnackbar("Success", "Item added to cart");
    } catch (e) {
      _showSnackbar("Error", "Failed to add to cart", success: false);
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> updateQuantity(
    String productId,
    int quantity, {
    required int size,
    required String color,
  }) async {
    if (quantity < 0) return;

    if (quantity == 0) {
      await removeFromCart(productId, size: size, color: color);
      return;
    }

    try {
      isLoading.value = true;

      final data = await _cartService.updateCartItem(
        productId,
        quantity,
        size: size,
        color: color,
      );

      cart.value = _parseCart(data);
    } catch (e) {
      _showSnackbar("Error", "Failed to update quantity", success: false);
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> removeFromCart(
    String productId, {
    required int size,
    required String color,
  }) async {
    try {
      isLoading.value = true;

      final data = await _cartService.removeFromCart(
        productId,
        size: size,
        color: color,
      );

      cart.value = _parseCart(data);
      _showSnackbar("Success", "Item removed from cart");
    } catch (e) {
      _showSnackbar("Error", "Failed to remove item", success: false);
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> clearCart() async {
    try {
      isLoading.value = true;
      final data = await _cartService.clearCart();
      cart.value = _parseCart(data);
      _showSnackbar("Success", "Cart cleared successfully");
    } catch (e) {
      cart.value = _emptyCart();
      _showSnackbar("Error", "Failed to clear cart", success: false);
    } finally {
      isLoading.value = false;
    }
  }

  void showClearCartDialog() {
    Get.dialog(
      AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: const Text('Clear Cart'),
        content: const Text(
          'Are you sure you want to remove all items from your cart?',
        ),
        actions: [
          TextButton(onPressed: () => Get.back(), child: const Text('Cancel')),
          ElevatedButton(
            onPressed: () async {
              Get.back();
              await clearCart();
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.red,
              foregroundColor: Colors.white,
            ),
            child: const Text('Clear'),
          ),
        ],
      ),
    );
  }

  void showDeleteItemDialog(CartItem item) {
    Get.dialog(
      AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: const Text('Remove Item'),
        content: Text('Remove ${item.product.name} from your cart?'),
        actions: [
          TextButton(onPressed: () => Get.back(), child: const Text('Cancel')),
          ElevatedButton(
            onPressed: () async {
              Get.back();
              await removeFromCart(
                item.product.id,
                size: item.size,
                color: item.color,
              );
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.red,
              foregroundColor: Colors.white,
            ),
            child: const Text('Remove'),
          ),
        ],
      ),
    );
  }

  String getItemCountText() {
    if (cart.value == null) return '0 items';
    final count = cart.value!.items.length;
    return '$count ${count == 1 ? 'item' : 'items'}';
  }

  double getItemTotalPrice(CartItem item, int index) {
    final updatedItem = cart.value?.items[index];
    return updatedItem != null
        ? updatedItem.price * updatedItem.quantity
        : item.price * item.quantity;
  }

  Widget buildProductImage(CartItem item, {double size = 80}) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(12),
      child: Container(
        width: size,
        height: size,
        color: Colors.grey[100],
        child: Image.network(
          item.product.images.isNotEmpty
              ? item.product.images[0]
              : 'https://via.placeholder.com/${size.toInt()}x${size.toInt()}.png?text=No+Image',
          fit: BoxFit.cover,
          errorBuilder: (context, error, stackTrace) {
            return Container(
              color: Colors.grey[200],
              child: const Icon(
                Icons.image_not_supported_rounded,
                size: 30,
                color: Colors.grey,
              ),
            );
          },
        ),
      ),
    );
  }

  int get totalItems {
    return cart.value?.items.fold(0, (sum, item) => sum! + item.quantity) ?? 0;
  }

  String get formattedTotal {
    final total = cart.value?.totalAmount ?? 0;
    return "\$${total.toStringAsFixed(2)}";
  }

  bool get hasItems {
    return cart.value != null && cart.value!.items.isNotEmpty;
  }
}
