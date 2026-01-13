import 'package:flutter/material.dart';
import 'package:tracking_system/helper/cart_item.dart';

class CartProvider with ChangeNotifier {
  List<CartItem> listOfCartItem = [];
  double total = 0;

  cartTotalPrice() {
    for (var element in listOfCartItem) {
      total += element.cartPrice();
    }
    notifyListeners();
  }

  addToCart(CartItem cartItem) {
    listOfCartItem.add(cartItem);
    notifyListeners();
  }

  removeFromCart(CartItem cartItem) {
    listOfCartItem.remove(cartItem);
    notifyListeners();
  }
}
