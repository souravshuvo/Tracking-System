import 'package:dropdown_search/dropdown_search.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:tracking_system/constants.dart';
import 'package:tracking_system/helper/cart_item.dart';
import 'package:tracking_system/helper/toaster.dart';
import 'package:tracking_system/model/order_list_model.dart';
import 'package:tracking_system/model/product_model.dart';
import 'package:tracking_system/model/store_model.dart';
import 'package:tracking_system/provider/cart_provider.dart';
import 'package:tracking_system/provider/product_provider.dart';
import 'package:provider/provider.dart';
import '../provider/route_plan_provider.dart';
import '../utility/hex_color.dart';

class OrderManagement extends StatefulWidget {
  static const String routeName = '/orderManagement';

  const OrderManagement({Key key}) : super(key: key);

  @override
  _OrderManagement createState() => _OrderManagement();
}

class _OrderManagement extends State<OrderManagement>
    with TickerProviderStateMixin {
  AnimationController bottomController;
  TabController _tabController;
  final _form = GlobalKey<FormState>();
  String storeName;
  String productName;
  double price;
  int quantity;
  int selectedIndex = 0;

  TextEditingController controller = TextEditingController();

  @override
  void initState() {
    getDataFromServer(context);
    //resetOrderList();

    bottomController = BottomSheet.createAnimationController(this);
    bottomController.duration = const Duration(seconds: 1);

    _tabController = TabController(length: 3, vsync: this);
    _tabController.addListener(() {
      selectedIndex = _tabController.index;
      setState(() {});
    });
    super.initState();
  }

  void getDataFromServer(BuildContext context) async {
    await context.read<ProductProvider>().getAllProduct();
    await context.read<ProductProvider>().getAllOrder();
    await context.read<RoutePlanProvider>().getShopMarker();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      appBar: AppBar(
        title: const Text(
          'Order Management',
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          children: [
            const SizedBox(
              height: 10,
            ),
            (selectedIndex == 0)
                ? Image.asset(
                    createOrderImg,
                    height: 180,
                    width: double.infinity,
                  )
                : (selectedIndex == 1)
                    ? Image.asset(
                        trackOrderImg,
                        height: 180,
                        width: double.infinity,
                      )
                    : Image.asset(
                        orderHistoryImg,
                        height: 180,
                        width: double.infinity,
                      ),
            const SizedBox(
              height: 10,
            ),
            context.watch<ProductProvider>().isLoading
                ? const CircularProgressIndicator()
                : Container(
                    decoration: BoxDecoration(
                      borderRadius: const BorderRadius.all(Radius.circular(25)),
                      color: Colors.grey.shade300,
                    ),
                    child: TabBar(
                      tabs: const [
                        Tab(
                          text: 'Create Order',
                        ),
                        Tab(
                          text: 'Track Order',
                        ),
                        Tab(
                          text: 'Order History',
                        )
                      ],
                      indicator: BoxDecoration(
                        borderRadius:
                            const BorderRadius.all(Radius.circular(25)),
                        color: HexColor('154F9B'),
                      ),
                      controller: _tabController,
                      indicatorSize: TabBarIndicatorSize.tab,
                    ),
                  ),
            Expanded(
              flex: 1,
              child: TabBarView(
                dragStartBehavior: DragStartBehavior.down,
                children: [
                  SingleChildScrollView(
                      child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const SizedBox(
                        height: 10,
                      ),
                      Form(
                        key: _form,
                        child: Column(
                          children: [
                            Container(
                                width: double.infinity,
                                height: 56,
                                decoration: BoxDecoration(
                                    color: Colors.white,
                                    borderRadius: BorderRadius.circular(15)),
                                child: Padding(
                                  padding: const EdgeInsets.only(
                                      left: 10, right: 10),

                                  child: DropdownSearch<Store>(
                                    //mode of dropdown
                                    mode: Mode.MENU,
                                    //to show search box
                                    showSearchBox: true,
                                    showSelectedItem: false,
                                    // list of dropdown items
                                    items: context
                                        .watch<RoutePlanProvider>()
                                        .storeList
                                        .map<Store>((e) => e)
                                        .toList(),
                                    itemAsString: (Store u) =>
                                        u.name.toString(),
                                    label: "Store",
                                    onChanged: (newValue) {
                                      setState(() {
                                        storeName = newValue.id.toString();
                                      });
                                    },
                                    //show selected item
                                  ),
                                )),

                            const SizedBox(
                              height: 10,
                            ),
                            Container(
                                width: double.infinity,
                                height: 56,
                                decoration: BoxDecoration(
                                    color: Colors.white,
                                    borderRadius: BorderRadius.circular(15)),
                                child: Padding(
                                    padding: const EdgeInsets.only(
                                        left: 10, right: 10),
                                  child: DropdownSearch<Product>(
                                    //mode of dropdown
                                    mode: Mode.MENU,
                                    //to show search box
                                    showSearchBox: true,
                                    showSelectedItem: false,
                                    // list of dropdown items
                                    items: context
                                        .watch<ProductProvider>()
                                        .listOfProduct
                                        .map<Product>((e) => e)
                                        .toList(),
                                    itemAsString: (Product u) =>
                                        u.productName.toString(),
                                    label: "Product",
                                    onChanged: (newValue) {
                                      setState(() {
                                        productName = newValue.productId.toString();
                                      });
                                    },
                                    //show selected item
                                  ),
                                )),

                            const SizedBox(
                              height: 10,
                            ),
                            Container(
                                width: double.infinity,
                                height: 56,
                                decoration: BoxDecoration(
                                    color: Colors.white,
                                    borderRadius: BorderRadius.circular(15)),
                                child: Padding(
                                  padding: const EdgeInsets.only(
                                      left: 10, right: 10),
                                  child: TextField(
                                    keyboardType: TextInputType.number,
                                    enabled: false,
                                    decoration: InputDecoration(
                                      filled: true,
                                      fillColor: Colors.white,
                                      enabledBorder: OutlineInputBorder(
                                        borderRadius: const BorderRadius.all(
                                            Radius.circular(15.0)),
                                        borderSide: BorderSide(
                                            color: Colors.grey.shade100),
                                      ),
                                      labelText: productName != null
                                          ? context
                                              .read<ProductProvider>()
                                              .getProductById(productName)
                                              .productPrice
                                              .toString()
                                          : '0',
                                      //border: const OutlineInputBorder(),
                                    ),
                                  ),
                                )),
                            const SizedBox(
                              height: 10,
                            ),
                            SizedBox(
                              height: 56,
                              child: TextField(
                                controller: controller,
                                keyboardType: TextInputType.number,
                                decoration: InputDecoration(
                                  filled: true,
                                  fillColor: Colors.white,
                                  errorText: controller.text.isNotEmpty
                                      ? 'Quantity Can\'t Be Empty'
                                      : null,
                                  enabledBorder: OutlineInputBorder(
                                    borderRadius: const BorderRadius.all(
                                        Radius.circular(15.0)),
                                    borderSide:
                                        BorderSide(color: Colors.grey.shade100),
                                  ),
                                  focusedBorder: OutlineInputBorder(
                                    borderRadius: const BorderRadius.all(
                                        Radius.circular(15.0)),
                                    borderSide:
                                        BorderSide(color: Colors.grey.shade100),
                                  ),
                                  hintText: "Quantity",
                                ),
                              ),
                            ),
                            const SizedBox(
                              height: 10,
                            ),
                            Container(
                              width: double.infinity,
                              padding:
                                  const EdgeInsets.symmetric(horizontal: 8),
                              height: 35,
                              child: ElevatedButton(
                                  child: const Text(
                                    'Add to Cart',
                                    style: TextStyle(
                                        color: Colors.white,
                                        letterSpacing: 0.6,
                                        fontSize: 20),
                                  ),
                                  onPressed: () {
                                    addToLocalCart();
                                  }),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(
                        height: 40,
                      ),
                      context.read<CartProvider>().listOfCartItem.isNotEmpty
                          ? Column(children: createOrderList())
                          : const Center(
                              child: Text('New Order list will appear here')),
                      context.read<CartProvider>().listOfCartItem.isNotEmpty
                          ? Container(
                              width: double.infinity,
                              padding:
                                  const EdgeInsets.symmetric(horizontal: 8),
                              height: 35,
                              child: ElevatedButton(
                                  onPressed: () async {
                                    var listOfCart = context
                                        .read<CartProvider>()
                                        .listOfCartItem;
                                    await context
                                        .read<CartProvider>()
                                        .cartTotalPrice();

                                    var orderValue =
                                        context.read<CartProvider>().total;
                                    await context
                                        .read<ProductProvider>()
                                        .createOrder(context, orderValue,
                                            storeName, listOfCart);
                                    if (context
                                            .read<ProductProvider>()
                                            .statusCode ==
                                        200) {
                                      context
                                          .read<CartProvider>()
                                          .listOfCartItem
                                          .clear();
                                      storeName = null;
                                      setState(() {});
                                    }
                                  },
                                  child: const Center(
                                      child: Text(
                                    'create order',
                                    style: TextStyle(
                                        color: Colors.white,
                                        letterSpacing: 0.6,
                                        fontSize: 20),
                                  ))),
                            )
                          : const Text('')
                    ],
                  )),
                  context.read<ProductProvider>().listOfPendingOrder.isNotEmpty
                      ? ListView(
                          children: tracking(),
                        )
                      : const Center(
                          child: Text('No Data'),
                        ),
                  context.read<ProductProvider>().listOfOrder.isNotEmpty
                      ? ListView(
                          children: history(),
                        )
                      : const Center(
                          child: Text('No Data'),
                        ),
                ],
                controller: _tabController,
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  void dispose() {
    _tabController.dispose();
    bottomController.dispose();
    controller.dispose();
    super.dispose();
  }

  List<Dismissible> createOrderList() {
    List<Dismissible> orderList = [];
    var listOfCart = context.read<CartProvider>().listOfCartItem;

    for (var element in listOfCart) {
      orderList.add(Dismissible(
        key: UniqueKey(),
        onDismissed: (_) {
          listOfCart.remove(element);
          setState(() {});
        },
        direction: DismissDirection.endToStart,
        background: Container(
          color: Colors.red,
          padding: const EdgeInsets.only(right: 20),
          alignment: Alignment.centerRight,
          child: const Icon(
            Icons.delete,
            size: 40,
            color: Colors.white,
          ),
        ),
        child: Row(
          children: [
            Expanded(
              flex: 5,
              child: Container(
                width: 220,
                height: 42,
                margin: const EdgeInsets.only(left: 20),
                child: Text(
                  element.product.productName.toString(),
                  maxLines: 2,
                  style: const TextStyle(
                      fontSize: 16, overflow: TextOverflow.visible,),
                ),
              ),
            ),
            Expanded(
              flex: 2,
              child: Container(
                width: 220,
                height: 42,
                margin: const EdgeInsets.only(left: 20),
                child: Text(
                  element.qty.toString(),
                  style: const TextStyle(fontSize: 16),
                ),
              ),
            ),
            Expanded(
              flex: 3,
              child: Container(
                width: 220,
                height: 42,
                margin: const EdgeInsets.only(left: 20),
                child: Text(
                  element.cartPrice().toString(),
                  style: const TextStyle(fontSize: 16),
                ),
              ),
            ),
          ],
        ),
      ));
    }

    return orderList;
  }

  List<Container> tracking() {
    List<Container> trackOrderList = [];

    for (OrderListModel order
        in context.read<ProductProvider>().listOfPendingOrder) {
      trackOrderList.add(Container(
        width: double.infinity,
        //margin: const EdgeInsets.all(5),
        height: 82,
        margin: const EdgeInsets.symmetric(vertical: 6),

        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(10),
          color: Colors.white,
          border: Border.all(
            color: Colors.grey.shade200,
            //                   <--- border color
            width: 1.0,
          ),
          //color: Colors.red,
        ),

        child: ListTile(
          title: Text(
            order.customer,
            style: txtHeadline3Style.copyWith(
                color: Colors.black87, fontWeight: FontWeight.w600),
          ),
          subtitle: Text(
            order.orderDate,
            style: txtLeaveStyle,
          ),
          isThreeLine: true,
          trailing: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                height: 30,
                width: 96,
                decoration: BoxDecoration(
                    color: HexColor('FFEFC4'),
                    borderRadius: const BorderRadius.all(Radius.circular(5)),
                    //shape: BoxShape.rectangle,
                    shape: BoxShape.rectangle),
                child: Center(
                    child: Text(
                  order.orderStatus,
                  style: TextStyle(color: HexColor('C29117')),
                )),
              ),
              const SizedBox(
                width: 21,
              ),
              InkWell(
                onTap: () {
                  showOrderProduct(context, order);
                },
                child: Container(
                  height: 30,
                  width: 38,
                  decoration: BoxDecoration(
                      color: Colors.grey.shade200,
                      borderRadius: const BorderRadius.all(Radius.circular(5)),
                      //shape: BoxShape.rectangle,
                      shape: BoxShape.rectangle),
                  child: Icon(
                    Icons.remove_red_eye_outlined,
                    color: Colors.grey.shade700,
                    size: 18,
                  ),
                ),
              ),
            ],
          ),
        ),
      ));
    }

    return trackOrderList;
  }

  List<Container> history() {
    List<Container> allOrderList = [];

    for (OrderListModel order in context.read<ProductProvider>().listOfOrder) {
      allOrderList.add(Container(
        width: double.infinity,
        //margin: const EdgeInsets.all(5),
        height: 82,
        margin: const EdgeInsets.symmetric(vertical: 6),

        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(10),
          color: Colors.white,
          border: Border.all(
            color: Colors.grey.shade200,
            //                   <--- border color
            width: 1.0,
          ),
          //color: Colors.red,
        ),

        child: ListTile(
          title: Text(
            order.customer,
            style: txtHeadline3Style.copyWith(
                color: Colors.black87, fontWeight: FontWeight.w600),
          ),
          subtitle: Text(
            order.orderDate,
            style: txtLeaveStyle,
          ),
          isThreeLine: true,
          trailing: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                height: 30,
                width: 96,
                decoration: BoxDecoration(
                    color: HexColor('FFEFC4'),
                    borderRadius: const BorderRadius.all(Radius.circular(5)),
                    //shape: BoxShape.rectangle,
                    shape: BoxShape.rectangle),
                child: Center(
                    child: Text(
                  order.orderStatus,
                  style: TextStyle(color: HexColor('C29117')),
                )),
              ),
              const SizedBox(
                width: 21,
              ),
              Container(
                height: 30,
                width: 38,
                decoration: BoxDecoration(
                    color: Colors.grey.shade200,
                    borderRadius: const BorderRadius.all(Radius.circular(5)),
                    //shape: BoxShape.rectangle,
                    shape: BoxShape.rectangle),
                child: Icon(
                  Icons.remove_red_eye_outlined,
                  color: Colors.grey.shade700,
                  size: 18,
                ),
              ),
            ],
          ),
        ),
      ));
    }

    return allOrderList;
  }

  void addToLocalCart() async {
    // print(controller.text);
    // print(productName);
    // print(storeName);

    if (controller.text.isNotEmpty &&
        productName != null &&
        storeName != null) {
      context.read<CartProvider>().addToCart(CartItem(
          context.read<ProductProvider>().getProductById(productName),
          int.parse(controller.text)));

      await context.read<ProductProvider>().getAllOrder();
      resetOrderForm();
    } else {
      // ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
      //   content: Text("Fill All Required Value"),
      //   duration: Duration(milliseconds: 1000),
      // ));

      Toaster.error("Fill All Required Value");
    }
  }

  resetOrderForm() {
    controller.text = '';
    productName = null;
    setState(() {});
  }

  showOrderProduct(BuildContext context, OrderListModel order) {
    showModalBottomSheet(
      transitionAnimationController: bottomController,
      shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(20.0))),
      context: context,
      builder: (BuildContext context) {
        return SingleChildScrollView(
          child: Center(
            child: Column(
              children: [
                const SizedBox(
                  height: 8,
                ),
                Text(
                  "${order.customer} order",
                  style: popUpHeader.copyWith(
                      color: Theme.of(context).primaryColor),
                ),
                const SizedBox(
                  height: 8,
                ),
                SingleChildScrollView(
                  child: Column(children: getOrderProductList(setState, order)),
                ),
                SizedBox(
                  width: MediaQuery.of(context).size.width - 20,
                  height: 40,
                  child: ElevatedButton(
                    child: const Text('CLOSE'),
                    onPressed: () => Navigator.pop(context),
                  ),
                ),
                const SizedBox(
                  height: 8,
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  getOrderProductList(StateSetter setState, OrderListModel order) {
    List<Container> orderItemList = [];
    for (Items item in order.items) {
      orderItemList.add(Container(
        padding: const EdgeInsets.only(left: 10, top: 10, bottom: 10),
        color: orderItemList.length.isEven
            ? Colors.grey.shade200
            : Colors.grey.shade100,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Expanded(
                flex: 1,
                child: Text(
                  (orderItemList.length + 1).toString(),
                  style: txtOrderSlipStyle,
                )),
            Expanded(
              flex: 6,
              child: Text(
                item.productName.toString(),
                style: txtOrderSlipStyle,
              ),
            ),
            Expanded(
              flex: 2,
              child: Text(
                item.productStore.toString(),
                style: txtOrderSlipStyle,
              ),
            ),
            Expanded(
              flex: 2,
              child: Text(
                item.productPrice.toString(),
                style: txtOrderSlipStyle,
              ),
            ),
          ],
        ),
      ));
    }
    return orderItemList;
  }
}
