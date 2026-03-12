import '../core/api_client.dart';

class CartService {
  final ApiClient _apiClient = ApiClient();

  Future<Map<String, dynamic>> addToCart(
      String productId,
      int quantity, {
        required int size,
        required String color,
      }) async {
    final response = await _apiClient.client.post(
      "/cart/add",
      data: {
        "productId": productId,
        "quantity": quantity,
        "size": size,
        "color": color,
      },
    );

    return _parseResponse(response.data);
  }

  Future<Map<String, dynamic>> updateCartItem(
      String productId,
      int quantity, {
        required int size,
        required String color,
      }) async {
    final response = await _apiClient.client.put(
      "/cart/update",
      data: {
        "productId": productId,
        "quantity": quantity,
        "size": size,
        "color": color,
      },
    );

    return _parseResponse(response.data);
  }

  Future<Map<String, dynamic>> removeFromCart(
      String productId, {
        required int size,
        required String color,
      }) async {
    final response = await _apiClient.client.delete(
      "/cart/remove",
      data: {
        "productId": productId,
        "size": size,
        "color": color,
      },
    );

    return _parseResponse(response.data);
  }

  Future<Map<String, dynamic>> clearCart() async {
    final response = await _apiClient.client.delete("/cart/clear");
    return _parseResponse(response.data);
  }

  Future<Map<String, dynamic>> getCart() async {
    final response = await _apiClient.client.get("/cart");
    return _parseResponse(response.data);
  }

  Map<String, dynamic> _parseResponse(dynamic data) {
    if (data is Map<String, dynamic>) {
      return data;
    } else {
      throw Exception("Unexpected response format");
    }
  }
}