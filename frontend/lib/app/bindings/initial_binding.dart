import 'package:get/get.dart';
import '../controllers/auth_controller.dart';
import '../controllers/user_controller.dart';
import '../controllers/product_controller.dart';
import '../controllers/cart_controller.dart';
import '../controllers/order_controller.dart';

class InitialBinding extends Bindings {
  @override
  void dependencies() {
    Get.put<AuthController>(AuthController(), permanent: true);

    Get.put<UserController>(UserController(), permanent: true);

    Get.put<ProductController>(ProductController(), permanent: true);

    Get.put<CartController>(CartController(), permanent: true);

    Get.put<OrderController>(OrderController(), permanent: true);
  }
}
