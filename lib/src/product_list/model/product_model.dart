class ProductsModel {
  int? id;
  String? productName;
  String? description;
  String? category;
  double? price;

  ProductsModel({
    this.id,
    this.productName,
    this.description,
    this.category,
    this.price,
  });

  factory ProductsModel.fromJson(Map<String, dynamic> json) {
    return ProductsModel(
      id: json['id'] as int?,
      productName: json['product_name'] as String?,
      description: json['description'] as String?,
      category: json['category'] as String?,
      price: (json['price'] as num?)?.toDouble(),
    );
  }
}
