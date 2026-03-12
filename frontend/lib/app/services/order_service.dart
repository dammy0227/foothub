import '../core/api_client.dart';

class OrderService {
  final ApiClient _apiClient = ApiClient();

  Future<dynamic> createOrder(Map<String, dynamic> orderData) async {
    try {
      final response = await _apiClient.client.post(
        "/orders",
        data: orderData,
      );
      return response.data;
    } catch (e) {
      rethrow;
    }
  }

  Future<dynamic> getMyOrders() async {
    try {
      final response = await _apiClient.client.get("/orders/my-orders");
      return response.data;
    } catch (e) {
      rethrow;
    }
  }

  Future<dynamic> cancelOrder(String id) async {
    try {
      final response = await _apiClient.client.put("/orders/$id/cancel");
      return response.data;
    } catch (e) {
      rethrow;
    }
  }

  Future<dynamic> getOrderById(String id) async {
    try {
      final response = await _apiClient.client.get("/orders/$id");
      return response.data;
    } catch (e) {
      rethrow;
    }
  }
}