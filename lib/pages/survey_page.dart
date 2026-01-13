// import 'package:flutter/material.dart';
//
// class Survey extends StatefulWidget {
//   static const String routeName = '/surveyPage';
//
//   @override
//   State<Survey> createState() => _SurveyState();
// }
//
// class _SurveyState extends State<Survey> {
//   final _form = GlobalKey<FormState>();
//   String storeName;
//   String productName;
//   double price;
//   int quantity;
//
//   TextEditingController valueController = TextEditingController();
//   TextEditingController textController = TextEditingController();
//
//   void onSave() {
//     if (valueController.text.isNotEmpty &&
//         textController.text.isNotEmpty &&
//         productName != null &&
//         storeName != null) {
//       context.read<CartProvider>().addToCart(CartItem(
//           context.read<ProductProvider>().getProductById(productName),
//           int.parse(controller.text)));
//       resetOrderForm();
//     } else {
//       ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
//         content: Text("Fill in properly"),
//         duration: Duration(milliseconds: 1000),
//       ));
//     }
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text(
//           'Survey',
//         ),
//       ),
//       body: SingleChildScrollView(
//           child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           const SizedBox(
//             height: 10,
//           ),
//           Form(
//             key: _form,
//             child: Column(
//               children: [
//                 Container(
//                     width: double.infinity,
//                     height: 56,
//                     decoration: BoxDecoration(
//                         color: Colors.white,
//                         borderRadius: BorderRadius.circular(15)),
//                     child: Padding(
//                       padding: const EdgeInsets.only(left: 10, right: 10),
//                       child: DropdownButton(
//                         isExpanded: true,
//                         underline: const SizedBox(),
//                         hint: const Text('Choose shop'),
//                         value: storeName,
//                         onChanged: (String newValue) {
//                           setState(() {
//                             storeName = newValue;
//                           });
//                         },
//                         items: context
//                             .watch<RoutePlanProvider>()
//                             .storeList
//                             .map<DropdownMenuItem<String>>((Store store) {
//                           return DropdownMenuItem<String>(
//                             value: store.id.toString(),
//                             child:
//                                 Text(store.name, overflow: TextOverflow.clip),
//                           );
//                         }).toList(),
//                       ),
//                     )),
//                 const SizedBox(
//                   height: 10,
//                 ),
//                 SizedBox(
//                   height: 56,
//                   child: TextField(
//                     controller: valueController,
//                     keyboardType: TextInputType.number,
//                     decoration: InputDecoration(
//                       filled: true,
//                       fillColor: Colors.white,
//                       errorText: valueController.text.isNotEmpty
//                           ? 'value Can\'t Be Empty'
//                           : null,
//                       enabledBorder: OutlineInputBorder(
//                         borderRadius:
//                             const BorderRadius.all(Radius.circular(15.0)),
//                         borderSide: BorderSide(color: Colors.grey.shade100),
//                       ),
//                       focusedBorder: OutlineInputBorder(
//                         borderRadius:
//                             const BorderRadius.all(Radius.circular(15.0)),
//                         borderSide: BorderSide(color: Colors.grey.shade100),
//                       ),
//                       hintText: "value",
//                     ),
//                   ),
//                 ),
//                 const SizedBox(
//                   height: 10,
//                 ),
//                 SizedBox(
//                   height: 56,
//                   child: TextField(
//                     controller: textController,
//                     keyboardType: TextInputType.text,
//                     decoration: InputDecoration(
//                       filled: true,
//                       fillColor: Colors.white,
//                       errorText: valueController.text.isNotEmpty
//                           ? 'text Can\'t Be Empty'
//                           : null,
//                       enabledBorder: OutlineInputBorder(
//                         borderRadius:
//                             const BorderRadius.all(Radius.circular(15.0)),
//                         borderSide: BorderSide(color: Colors.grey.shade100),
//                       ),
//                       focusedBorder: OutlineInputBorder(
//                         borderRadius:
//                             const BorderRadius.all(Radius.circular(15.0)),
//                         borderSide: BorderSide(color: Colors.grey.shade100),
//                       ),
//                       hintText: "text",
//                     ),
//                   ),
//                 ),
//                 Container(
//                   width: double.infinity,
//                   padding: const EdgeInsets.symmetric(horizontal: 8),
//                   height: 35,
//                   child: Row(
//                     children: [
//                       ElevatedButton(
//                           child: const Text(
//                             'submit',
//                             style: TextStyle(
//                                 color: Colors.white,
//                                 letterSpacing: 0.6,
//                                 fontSize: 20),
//                           ),
//                           onPressed: () {
//                             onSave();
//                           }),
//                       ElevatedButton(
//                           child: const Text(
//                             'Reset',
//                             style: TextStyle(
//                                 color: Colors.white,
//                                 letterSpacing: 0.6,
//                                 fontSize: 20),
//                           ),
//                           onPressed: () {
//                             _form.currentState.reset();
//                           }),
//                     ],
//                   ),
//                 ),
//               ],
//             ),
//           ),
//           const SizedBox(
//             height: 40,
//           ),
//           context.read<CartProvider>().listOfCartItem.isNotEmpty
//               ? Column(children: createOrderList())
//               : const Center(child: Text('New Order list will appear here')),
//           context.read<CartProvider>().listOfCartItem.isNotEmpty
//               ? Container(
//                   width: double.infinity,
//                   padding: const EdgeInsets.symmetric(horizontal: 8),
//                   height: 35,
//                   child: ElevatedButton(
//                       onPressed: () {
//                         context.read<CartProvider>().listOfCartItem.clear();
//                         setState(() {});
//                       },
//                       child: const Center(
//                           child: Text(
//                         'create order',
//                         style: TextStyle(
//                             color: Colors.white,
//                             letterSpacing: 0.6,
//                             fontSize: 20),
//                       ))),
//                 )
//               : const Text('')
//         ],
//       )),
//     );
//   }
// }
