class ProductModel {
  String id;
  String name;
  String description;
  double price;
  List<String> images;
  String category;
  List<int> sizes;
  List<String> colors;
  int stock;
  double ratings;
  int numReviews;

  ProductModel({
    required this.id,
    required this.name,
    required this.description,
    required this.price,
    required this.images,
    required this.category,
    required this.sizes,
    required this.colors,
    required this.stock,
    this.ratings = 0,
    this.numReviews = 0,
  });

  factory ProductModel.fromJson(Map<String, dynamic> json) {
    return ProductModel(
      id: json['_id'] ?? '',
      name: json['name'] ?? '',
      description: json['description'] ?? '',
      price: (json['price'] ?? 0).toDouble(),
      images: List<String>.from(json['images']?.map((i) => i['url']) ?? []),
      category: json['category'] ?? '',
      sizes: List<int>.from(json['sizes'] ?? []),
      colors: List<String>.from(json['colors'] ?? []),
      stock: json['stock'] ?? 0,
      ratings: (json['ratings'] ?? 0).toDouble(),
      numReviews: json['numReviews'] ?? 0,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      '_id': id,
      'name': name,
      'description': description,
      'price': price,
      'images': images.map((url) => {'url': url}).toList(),
      'category': category,
      'sizes': sizes,
      'colors': colors,
      'stock': stock,
      'ratings': ratings,
      'numReviews': numReviews,
    };
  }
}
