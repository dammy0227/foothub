import 'product_model.dart';

class CartItem {
  ProductModel product;
  int quantity;
  int size;
  String color;
  double price;

  CartItem({
    required this.product,
    required this.quantity,
    required this.size,
    required this.color,
    required this.price,
  });

  factory CartItem.fromJson(Map<String, dynamic> json) {
    final productData = json['product'];
    final ProductModel product = (productData is String)
        ? ProductModel(
            id: productData,
            name: '',
            description: '',
            price: 0,
            images: [],
            category: '',
            sizes: [],
            colors: [],
            stock: 0,
          )
        : ProductModel.fromJson(productData);

    return CartItem(
      product: product,
      quantity: json['quantity'] ?? 1,
      size: json['size'] ?? 0,
      color: json['color'] ?? '',
      price: (json['price'] ?? 0).toDouble(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'product': product.toJson(),
      'quantity': quantity,
      'size': size,
      'color': color,
      'price': price,
    };
  }
}

class CartModel {
  List<CartItem> items;
  double totalAmount;

  CartModel({required this.items, required this.totalAmount});

  factory CartModel.fromJson(Map<String, dynamic> json) {
    return CartModel(
      items: List<CartItem>.from(
        (json['items'] ?? []).map((item) => CartItem.fromJson(item)),
      ),
      totalAmount: (json['totalAmount'] ?? 0).toDouble(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'items': items.map((item) => item.toJson()).toList(),
      'totalAmount': totalAmount,
    };
  }
}
