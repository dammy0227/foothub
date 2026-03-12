import 'cart_model.dart';

class OrderModel {
  String id;
  List<CartItem> items;
  double totalAmount;
  Map<String, dynamic> shippingAddress;
  String paymentMethod;
  String paymentStatus;
  String orderStatus;
  bool isPaid;
  bool isDelivered;
  DateTime createdAt;

  OrderModel({
    required this.id,
    required this.items,
    required this.totalAmount,
    required this.shippingAddress,
    required this.paymentMethod,
    required this.paymentStatus,
    required this.orderStatus,
    required this.isPaid,
    required this.isDelivered,
    required this.createdAt,
  });

  factory OrderModel.fromJson(Map<String, dynamic> json) {
    return OrderModel(
      id: json['_id'] ?? '',
      items: List<CartItem>.from(
          (json['items'] ?? []).map((i) => CartItem.fromJson(i))),
      totalAmount: (json['totalAmount'] ?? 0).toDouble(),
      shippingAddress: json['shippingAddress'] ?? {},
      paymentMethod: json['paymentMethod'] ?? '',
      paymentStatus: json['paymentStatus'] ?? 'pending',
      orderStatus: json['orderStatus'] ?? 'processing',
      isPaid: json['isPaid'] ?? false,
      isDelivered: json['isDelivered'] ?? false,
      createdAt: DateTime.parse(json['createdAt']),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'items': items.map((i) => i.toJson()).toList(),
      'totalAmount': totalAmount,
      'shippingAddress': shippingAddress,
      'paymentMethod': paymentMethod,
      'paymentStatus': paymentStatus,
      'orderStatus': orderStatus,
      'isPaid': isPaid,
      'isDelivered': isDelivered,
      'createdAt': createdAt.toIso8601String(),
    };
  }
}