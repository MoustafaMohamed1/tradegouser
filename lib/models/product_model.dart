class ProductModel {
  final String id;
  final String name;
  final String storeName;
  final String price;
  final double rating;
  final String? distance;
  final String? deliveryTime;
  final String imageUrl;
  final String? badge;

  ProductModel({
    this.deliveryTime,
    required this.id,
    required this.name,
    required this.storeName,
    required this.price,
    required this.rating,
    this.distance,
    required this.imageUrl,
    this.badge,
  });
}
