class OrderListModel {
  OrderListModel({
      this.customer, 
      this.orderValue, 
      this.orderStatus, 
      this.orderDate, 
      this.deliveryDate, 
      this.items,});

  OrderListModel.fromJson(dynamic json) {
    customer = json['customer'];
    orderValue = json['order_value'];
    orderStatus = json['order_status'];
    orderDate = json['order_date'];
    deliveryDate = json['delivery_date'];
    if (json['items'] != null) {
      items = [];
      json['items'].forEach((v) {
        items.add(Items.fromJson(v));
      });
    }
  }
  String customer;
  num orderValue;
  String orderStatus;
  String orderDate;
  String deliveryDate;
  List<Items> items;
OrderListModel copyWith({  String customer,
  num orderValue,
  String orderStatus,
  String orderDate,
  String deliveryDate,
  List<Items> items,
}) => OrderListModel(  customer: customer ?? this.customer,
  orderValue: orderValue ?? this.orderValue,
  orderStatus: orderStatus ?? this.orderStatus,
  orderDate: orderDate ?? this.orderDate,
  deliveryDate: deliveryDate ?? this.deliveryDate,
  items: items ?? this.items,
);
  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['customer'] = customer;
    map['order_value'] = orderValue;
    map['order_status'] = orderStatus;
    map['order_date'] = orderDate;
    map['delivery_date'] = deliveryDate;
    if (items != null) {
      map['items'] = items.map((v) => v.toJson()).toList();
    }
    return map;
  }

}

class Items {
  Items({
      this.productName, 
      this.vendor, 
      this.productPrice, 
      this.productImage, 
      this.productStore, 
      this.reorderLimit,});

  Items.fromJson(dynamic json) {
    productName = json['product_name'];
    vendor = json['vendor'];
    productPrice = json['product_price'];
    productImage = json['product_image'];
    productStore = json['product_store'];
    reorderLimit = json['reorder_limit'];
  }
  String productName;
  String vendor;
  num productPrice;
  String productImage;
  num productStore;
  num reorderLimit;
Items copyWith({  String productName,
  String vendor,
  num productPrice,
  String productImage,
  num productStore,
  num reorderLimit,
}) => Items(  productName: productName ?? this.productName,
  vendor: vendor ?? this.vendor,
  productPrice: productPrice ?? this.productPrice,
  productImage: productImage ?? this.productImage,
  productStore: productStore ?? this.productStore,
  reorderLimit: reorderLimit ?? this.reorderLimit,
);
  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['product_name'] = productName;
    map['vendor'] = vendor;
    map['product_price'] = productPrice;
    map['product_image'] = productImage;
    map['product_store'] = productStore;
    map['reorder_limit'] = reorderLimit;
    return map;
  }

}