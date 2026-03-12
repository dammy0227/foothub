import 'package:get/get.dart';
import '../views/splash/splash_page.dart';
import '../views/auth/login_page.dart';
import '../views/auth/register_page.dart';
import '../views/home/home_page.dart';
import '../views/home/product_detail_page.dart';
import '../views/home/cart_page.dart';
import '../views/order/checkout_page.dart';
import '../views/order/order_history_page.dart';
import '../views/order/order_detail_page.dart';
import '../views/home/profile_page.dart';
import 'app_routes.dart';

class AppPages {
  static final routes = [
    GetPage(
      name: AppRoutes.splash,
      page: () => const SplashPage(),
    ),
    GetPage(
      name: AppRoutes.login,
      page: () => LoginPage(),
    ),
    GetPage(
      name: AppRoutes.register,
      page: () => RegisterPage(),
    ),
    GetPage(
      name: AppRoutes.home,
      page: () => const HomePage(),
    ),
    GetPage(
      name: AppRoutes.productDetail,
      page: () => ProductDetailPage(productId: Get.parameters['id'] ?? ''),
    ),
    GetPage(
      name: AppRoutes.cart,
      page: () => const CartPage(),
    ),
    GetPage(
      name: AppRoutes.checkout,
      page: () => const CheckoutPage(),
    ),
    GetPage(
      name: AppRoutes.orderHistory,
      page: () => const OrderHistoryPage(),
    ),
    GetPage(
      name: AppRoutes.orderDetail,
      page: () => OrderDetailPage(orderId: Get.parameters['id'] ?? ''),
    ),
    GetPage(
      name: AppRoutes.profile,
      page: () => const ProfilePage(),
    ),
  ];
}