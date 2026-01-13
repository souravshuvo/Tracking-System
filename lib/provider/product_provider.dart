import 'dart:convert';
import 'dart:ffi';

import 'package:flutter/material.dart';
import 'package:tracking_system/helper/cart_item.dart';
import 'package:tracking_system/helper/toaster.dart';

import '../model/order_list_model.dart';
import '../model/product_model.dart';
import '../network/network.dart';

class ProductProvider with ChangeNotifier {
  List<Product> listOfProduct = [];
  List<OrderListModel> listOfPendingOrder = [];
  List<OrderListModel> listOfOrder = [];
  int statusCode = 0;
  bool isLoading= false;

  Future<void> getAllOrder() async {
    isLoading= true;
    listOfPendingOrder.clear();
    listOfOrder.clear();
    var res = await Network().getData('orders');
    var body = json.decode(res.body);
    //print(body);

    if (res.statusCode == 200) {
      statusCode = res.statusCode;
      for (var item in body['data']['history']) {
        listOfOrder.add(OrderListModel.fromJson(item));
      }

      for (var item in body['data']['pending']) {
        listOfPendingOrder.add(OrderListModel.fromJson(item));
      }
      isLoading= false;
      //print(listOfProduct.length);
      notifyListeners();
    }
  }

  Future<void> getAllProduct() async {
    isLoading= true;
    listOfProduct.clear();
    var res = await Network().getData('products');
    var body = json.decode(res.body);
    //print(body);

    if (res.statusCode == 200) {
      statusCode = res.statusCode;
      for (var item in body['data']) {
        listOfProduct.add(Product.fromJson(item));
      }
      //print(listOfProduct.length);
      isLoading= false;
      notifyListeners();
    }
  }

  Product getProductById(String id) {
    for (var element in listOfProduct) {
      if (element.productId.toString() == id) {
        return element;
      }
    }
    return null;
  }

  Future<void> createOrder(BuildContext context, double orderValue,
      String store_id, List<CartItem> cart) async {
    isLoading= true;
    try {
      var data = {
        'store_id': store_id,
        'order_value': orderValue,
        'details': cart,
      };

      //print(data.toString());

      var res = await Network().postData(data, "orders");

      var body = json.decode(res.body);

      //print(body.toString());
      if (res.statusCode == 200) {
        await getAllOrder();
        Toaster.success('Order create successfully');
        statusCode = res.statusCode;
      }
    } catch (e) {
      Toaster.error('Order create Failed', error: "$e");
    }
    isLoading= false;
    notifyListeners();
  }

}
