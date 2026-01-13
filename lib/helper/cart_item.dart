import '../model/product_model.dart';

class CartItem {
  Product product;
  int qty;

  CartItem(this.product, this.qty);

  CartItem.fromJson(Map<String, dynamic> json)
      : product = json['product'],
        qty = json['qty'];

  Map<String, dynamic> toJson() {
    return {
      'product_id': product.productId,
      'item_value': cartPrice(),
      'item_qty': qty,
    };
  }

  double cartPrice() {
    return product.productPrice * qty;
  }

  @override
  String toString() {
    return '{product_id: ${product.productId},item_value:${cartPrice()}, item_qty: $qty}';
  }
}
