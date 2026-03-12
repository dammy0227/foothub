import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../app/controllers/product_controller.dart';
import '../../app/controllers/cart_controller.dart';
import '../../app/controllers/order_controller.dart';
import '../../app/controllers/auth_controller.dart';
import '../../widgets/layout/bottom_navbar.dart';
import 'home_tab.dart';
import 'product_list_page.dart';
import 'cart_page.dart';
import 'profile_page.dart';
import '../order/order_history_page.dart';

class HomePage extends StatefulWidget {
  final int initialTab;

  const HomePage({super.key, this.initialTab = 0});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  late int _currentIndex;

  final AuthController authController = Get.put(AuthController());
  final ProductController productController = Get.put(ProductController());
  final CartController cartController = Get.put(CartController());
  final OrderController orderController = Get.put(OrderController());

  late final List<Widget> _pages;

  @override
  void initState() {
    super.initState();
    _currentIndex = widget.initialTab;

    _pages = [
      HomeTab(),
      const ProductListPage(),
      const CartPage(),
      const OrderHistoryPage(),
      const ProfilePage(),
    ];

    // Only fetch data after user logs in
    ever(authController.isLoggedIn, (loggedIn) {
      if (loggedIn == true) {
        productController.fetchProducts();
        cartController.fetchCart();
        orderController.safeFetchMyOrders();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _pages[_currentIndex],
      bottomNavigationBar: BottomNavBar(
        currentIndex: _currentIndex,
        onTap: (index) => setState(() => _currentIndex = index),
      ),
    );
  }
}
