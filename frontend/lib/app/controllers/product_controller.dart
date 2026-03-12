import 'package:get/get.dart';
import '../models/product_model.dart';
import '../services/product_service.dart';

class ProductController extends GetxController {
  final ProductService _productService = ProductService();

  RxList<ProductModel> products = <ProductModel>[].obs;
  RxBool isListLoading = false.obs;

  Rxn<ProductModel> selectedProduct = Rxn<ProductModel>();
  RxBool isDetailLoading = false.obs;

  RxString selectedCategory = ''.obs;
  RxString searchQuery = ''.obs;
  RxString priceOrder = ''.obs;

  @override
  void onInit() {
    super.onInit();
    fetchProducts();
  }

  Future<void> fetchProducts() async {
    try {
      isListLoading.value = true;

      final data = await _productService.getProducts(
        category: selectedCategory.value.isEmpty
            ? null
            : selectedCategory.value,
        search: searchQuery.value.isEmpty ? null : searchQuery.value,
        priceOrder: priceOrder.value.isEmpty ? null : priceOrder.value,
      );

      products.value = data
          .map((p) => ProductModel.fromJson(p as Map<String, dynamic>))
          .toList();
    } catch (e) {
      products.clear();
    } finally {
      isListLoading.value = false;
    }
  }

  void searchProducts(String query) {
    searchQuery.value = query;
    fetchProducts();
  }

  void filterByCategory(String category) {
    selectedCategory.value = category;
    fetchProducts();
  }

  void sortProducts(String order) {
    priceOrder.value = order;
    fetchProducts();
  }

  void clearFilter() {
    selectedCategory.value = '';
    searchQuery.value = '';
    priceOrder.value = '';
    fetchProducts();
  }

  Future<void> fetchProductById(String id) async {
    try {
      isDetailLoading.value = true;

      final data = await _productService.getSingleProduct(id);

      if (data != null) {
        selectedProduct.value = ProductModel.fromJson(
          data as Map<String, dynamic>,
        );
      } else {
        selectedProduct.value = null;
      }
    } catch (e) {
      selectedProduct.value = null;
    } finally {
      isDetailLoading.value = false;
    }
  }

  void clearSelectedProduct() {
    selectedProduct.value = null;
  }
}
