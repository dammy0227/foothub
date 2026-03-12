import '../core/api_client.dart';

class ProductService {
  final ApiClient _apiClient = ApiClient();

  /// Get all products
  Future<List<dynamic>> getProducts({
    String? category,
    String? search,
    String? priceOrder,
  }) async {
    final queryParams = <String, dynamic>{};

    if (category != null && category.isNotEmpty) queryParams['category'] = category;
    if (search != null && search.isNotEmpty) queryParams['search'] = search;
    if (priceOrder != null && priceOrder.isNotEmpty) queryParams['priceOrder'] = priceOrder;

    final response = await _apiClient.client.get(
      "/products",
      queryParameters: queryParams,
    );

    return response.data['products'] ?? [];
  }

  /// Get single product by ID
  Future<dynamic> getSingleProduct(String id) async {
    final response = await _apiClient.client.get("/products/$id");
    return response.data['product'];
  }
}