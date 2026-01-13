class Product {
  Product({
    this.productId,
    this.productName,
    this.vendorName,
    this.productPrice,
    this.productStore,
  });

  Product.fromJson(dynamic json) {
    productId = json['product_id'];
    productName = json['product_name'];
    vendorName = json['vendor_name'];
    productPrice = (json['product_price']).toDouble();
    productStore = json['product_store'];
  }
  int productId;
  String productName;
  String vendorName;
  double productPrice;
  int productStore;
  Product copyWith({
    int productId,
    String productName,
    String vendorName,
    double productPrice,
    int productStore,
  }) =>
      Product(
        productId: productId ?? this.productId,
        productName: productName ?? this.productName,
        vendorName: vendorName ?? this.vendorName,
        productPrice: productPrice ?? this.productPrice,
        productStore: productStore ?? this.productStore,
      );
  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['product_id'] = productId;
    map['product_name'] = productName;
    map['vendor_name'] = vendorName;
    map['product_price'] = productPrice;
    map['product_store'] = productStore;
    return map;
  }

  @override
  String toString() {
    return '{productId: $productId, productName: $productName, vendorName: $vendorName, productPrice: $productPrice, productStore: $productStore}';
  }
}
