// // import 'package:flutter/material.dart';
// //
// // class Productpage extends StatelessWidget {
// //   @override
// //   Widget build(BuildContext context) {
// //     return Scaffold(
// //       backgroundColor: Color(0xffE5f3f3),
// //       body: Column(
// //         children: [
// //           SizedBox(height: 20,),
// //           Text("    Products List",style: TextStyle(fontSize: 15,fontWeight: FontWeight.bold),),
// //           SizedBox(height: 20,),
// //         Row(
// //             children: [
// //               SizedBox(
// //                 height:20,
// //                 child: TextField(
// //                   decoration: InputDecoration(
// //                     hintText: "Search Products",
// //                     fillColor: Colors.white,
// //                     filled: true,
// //                     prefixIcon: Icon(Icons.search),
// //                     border: OutlineInputBorder(
// //                       borderRadius: BorderRadius.circular(10),
// //                       borderSide: BorderSide.none,
// //                     ),
// //
// //                   ),
// //                 ),
// //               ),
// //             ],
// //           )
// //         ],
// //       )
// //     );
// //   }
// // }
//
// import 'package:flutter/material.dart';
//
// class Productpage extends StatefulWidget {
//   @override
//   State<Productpage> createState() => _ProductpageState();
// }
//
// class _ProductpageState extends State<Productpage> {
//   @override
//   Widget build(BuildContext context) {
//     List<ProductModel> products = [
//
//       ProductModel(
//         name: "Wireless Earbuds Pro",
//         category: "Electronics > Audio",
//         image: "assets/images/earbuds.jpeg",
//         price: 129,
//         stock: 45,
//       ),
//
//       ProductModel(
//         name: "Smart Watch",
//         category: "Electronics > Wearables",
//         image: "assets/images/earbuds.jpeg",
//         price: 199,
//         stock: 20,
//       ),
//
//     ];
//     TextEditingController nameController = TextEditingController();
//     TextEditingController categoryController = TextEditingController();
//     TextEditingController priceController = TextEditingController();
//     TextEditingController stockController = TextEditingController();
//     return Scaffold(
//       backgroundColor: const Color(0xffE5f3f3),
//       body: SafeArea(
//         child: Padding(
//         padding: const EdgeInsets.symmetric(horizontal: 12),
//         child: Column(
//           children: [
//             const SizedBox(height: 20),
//
//             const Align(
//               alignment: Alignment.centerLeft,
//               child: Text(
//                 "Products List",
//                 style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
//               ),
//             ),
//
//             const SizedBox(height: 20),
//             // Row(
//             //     children: [
//             // Padding(
//             //   padding: EdgeInsets.only(right: 50),
//             //   child:
//             //       SizedBox(
//             //         child: TextField(
//             //           decoration: InputDecoration(
//             //             hintText: "Search Products...",
//             //             visualDensity: const VisualDensity(
//             //               horizontal: 0,
//             //               vertical: -4,
//             //             ),
//             //             hintStyle: const TextStyle(fontSize: 14),
//             //             filled: true,
//             //             fillColor: Colors.white,
//             //             isDense: true,
//             //             prefixIcon: const Icon(Icons.search),
//             //             border: OutlineInputBorder(
//             //               borderRadius: BorderRadius.circular(10),
//             //               borderSide: BorderSide.none,
//             //             ),
//             //           ),
//             //         ),
//             //       ),
//             //
//             //   ),
//             // ]),
//             Row(
//               children: [
//                 SizedBox(
//                   width: MediaQuery.of(context).size.width * 0.6,
//                   child: TextField(
//                     decoration: InputDecoration(
//                       hintText: "Search Products...",
//                       hintStyle: const TextStyle(fontSize: 14),
//                       filled: true,
//                       fillColor: Colors.white,
//                       visualDensity: VisualDensity(horizontal: 0, vertical: -3),
//                       isDense: true,
//                       prefixIcon: const Icon(Icons.search),
//                       border: OutlineInputBorder(
//                         borderRadius: BorderRadius.circular(10),
//                         borderSide: BorderSide.none,
//                       ),
//                     ),
//                   ),
//                 ),
//                 const SizedBox(width: 10),
//                 ElevatedButton(
//                   onPressed: () {
//                         showDialog(
//                           context: context,
//                           builder: (context) {
//
//                             return AlertDialog(
//
//                               title: Text("Add Product"),
//
//                               content: Column(
//                                 mainAxisSize: MainAxisSize.min,
//                                 children: [
//
//                                   TextField(
//                                     controller: nameController,
//                                     decoration: InputDecoration(
//                                       hintText: "Product Name",
//                                     ),
//                                   ),
//
//                                   SizedBox(height:10),
//
//                                   TextField(
//                                     controller: categoryController,
//                                     decoration: InputDecoration(
//                                       hintText: "Category",
//                                     ),
//                                   ),
//
//                                   SizedBox(height:10),
//
//                                   TextField(
//                                     controller: priceController,
//                                     keyboardType: TextInputType.number,
//                                     decoration: InputDecoration(
//                                       hintText: "Price",
//                                     ),
//                                   ),
//
//                                   SizedBox(height:10),
//
//                                   TextField(
//                                     controller: stockController,
//                                     keyboardType: TextInputType.number,
//                                     decoration: InputDecoration(
//                                       hintText: "Stock",
//                                     ),
//                                   ),
//
//                                 ],
//                               ),
//
//                               actions: [
//
//                                 ElevatedButton(
//                                   onPressed: () {
//
//                                     setState(() {
//
//                                       products.add(
//                                         ProductModel(
//                                           name: nameController.text,
//                                           category: categoryController.text,
//                                           image: "assets/images/earbuds.jpeg",
//                                           price: double.parse(priceController.text),
//                                           stock: int.parse(stockController.text),
//                                         ),
//                                       );
//
//                                     });
//
//                                     nameController.clear();
//                                     categoryController.clear();
//                                     priceController.clear();
//                                     stockController.clear();
//
//                                     Navigator.pop(context);
//
//                                   },
//                                   child: Text("Add"),
//                                 )
//
//                               ],
//
//                             );
//
//                           },
//                         );
//                   },
//                   style: ElevatedButton.styleFrom(
//                     backgroundColor: Color(0xff1f5e6d),
//                     foregroundColor: Colors.white,
//                       shape:RoundedRectangleBorder(
//                         borderRadius: BorderRadiusGeometry.circular(10),
//                       ),
//                       visualDensity: VisualDensity(horizontal: 0,vertical: -1)
//                   ),
//                   child: Text("+  Add New"),
//                 ),
//               ],
//             ),
//             Container(
//               color: Color(0xffE5f3f3),
//               child: Row(
//                 children: [
//                   SizedBox(width: 100,),
//                   Text("Items",style: TextStyle(fontWeight:FontWeight.bold),),
//                   SizedBox(width: 130,),
//                   Text("Price",style: TextStyle(fontWeight:FontWeight.bold)),
//                   SizedBox(width: 20),
//                   Text("Stock",style: TextStyle(fontWeight:FontWeight.bold)),
//                 ],
//               ),
//             ),
//             // Card(
//             //   child:
//             //   Column(
//             //     children: [
//             //       Row(
//             //         children: [
//             //
//             //           ClipRRect(
//             //             borderRadius: BorderRadius.circular(8),
//             //             child: Image.asset(
//             //               "assets/images/earbuds.jpeg",
//             //               width: 50,
//             //               height: 50,
//             //               fit: BoxFit.cover,
//             //             ),
//             //           ),
//             //
//             //           const SizedBox(width: 10),
//             //
//             //           Expanded(
//             //             child: Column(
//             //               crossAxisAlignment: CrossAxisAlignment.start,
//             //               children: const [
//             //                 Text(
//             //                   "Wireless Earbuds Pro",
//             //                   style: TextStyle(fontWeight: FontWeight.bold),
//             //                 ),
//             //                 Text(
//             //                   "Electronics > Audio",
//             //                   style: TextStyle(fontSize: 12, color: Colors.grey),
//             //                 ),
//             //               ],
//             //             ),
//             //           ),
//             //
//             //           const SizedBox(width: 10),
//             //
//             //           const Text(
//             //             "\$129",
//             //             style: TextStyle(fontWeight: FontWeight.bold),
//             //           ),
//             //
//             //           const SizedBox(width: 20),
//             //
//             //           Column(
//             //             children: const [
//             //               Text("45", style: TextStyle(fontWeight: FontWeight.bold)),
//             //               Text("in Stock", style: TextStyle(fontSize: 11)),
//             //             ],
//             //           ),
//             //           SizedBox(width:5)
//             //
//             //         ],
//             //       ),
//             //       Divider(thickness: 1,color: Colors.grey,),
//             //
//             //       Row(
//             //         children: [
//             //
//             //           ClipRRect(
//             //             borderRadius: BorderRadius.circular(8),
//             //             child: Image.asset(
//             //               "assets/images/earbuds.jpeg",
//             //               width: 50,
//             //               height: 50,
//             //               fit: BoxFit.cover,
//             //             ),
//             //           ),
//             //
//             //           const SizedBox(width: 10),
//             //
//             //           Expanded(
//             //             child: Column(
//             //               crossAxisAlignment: CrossAxisAlignment.start,
//             //               children: const [
//             //                 Text(
//             //                   "Wireless Earbuds Pro",
//             //                   style: TextStyle(fontWeight: FontWeight.bold),
//             //                 ),
//             //                 Text(
//             //                   "Electronics > Audio",
//             //                   style: TextStyle(fontSize: 12, color: Colors.grey),
//             //                 ),
//             //               ],
//             //             ),
//             //           ),
//             //
//             //           const SizedBox(width: 10),
//             //
//             //           const Text(
//             //             "\$129",
//             //             style: TextStyle(fontWeight: FontWeight.bold),
//             //           ),
//             //
//             //           const SizedBox(width: 20),
//             //
//             //           Column(
//             //             children: const [
//             //               Text("45", style: TextStyle(fontWeight: FontWeight.bold)),
//             //               Text("in Stock", style: TextStyle(fontSize: 11)),
//             //             ],
//             //           ),
//             //           SizedBox(width:5)
//             //
//             //         ],
//             //       ),
//             //       Divider(thickness: 1,color: Colors.grey,),
//             //
//             //       Row(
//             //         children: [
//             //
//             //           ClipRRect(
//             //             borderRadius: BorderRadius.circular(8),
//             //             child: Image.asset(
//             //               "assets/images/earbuds.jpeg",
//             //               width: 50,
//             //               height: 50,
//             //               fit: BoxFit.cover,
//             //             ),
//             //           ),
//             //
//             //           const SizedBox(width: 10),
//             //
//             //           Expanded(
//             //             child: Column(
//             //               crossAxisAlignment: CrossAxisAlignment.start,
//             //               children: const [
//             //                 Text(
//             //                   "Wireless Earbuds Pro",
//             //                   style: TextStyle(fontWeight: FontWeight.bold),
//             //                 ),
//             //                 Text(
//             //                   "Electronics > Audio",
//             //                   style: TextStyle(fontSize: 12, color: Colors.grey),
//             //                 ),
//             //               ],
//             //             ),
//             //           ),
//             //
//             //           const SizedBox(width: 10),
//             //
//             //           const Text(
//             //             "\$129",
//             //             style: TextStyle(fontWeight: FontWeight.bold),
//             //           ),
//             //
//             //           const SizedBox(width: 20),
//             //
//             //           Column(
//             //             children: const [
//             //               Text("45", style: TextStyle(fontWeight: FontWeight.bold)),
//             //               Text("in Stock", style: TextStyle(fontSize: 11)),
//             //             ],
//             //           ),
//             //           SizedBox(width:5)
//             //
//             //         ],
//             //       ),
//             //       Divider(thickness: 1,color: Colors.grey,),
//             //       Row(
//             //         children: [
//             //
//             //           ClipRRect(
//             //             borderRadius: BorderRadius.circular(8),
//             //             child: Image.asset(
//             //               "assets/images/earbuds.jpeg",
//             //               width: 50,
//             //               height: 50,
//             //               fit: BoxFit.cover,
//             //             ),
//             //           ),
//             //
//             //           const SizedBox(width: 10),
//             //
//             //           Expanded(
//             //             child: Column(
//             //               crossAxisAlignment: CrossAxisAlignment.start,
//             //               children: const [
//             //                 Text(
//             //                   "Wireless Earbuds Pro",
//             //                   style: TextStyle(fontWeight: FontWeight.bold),
//             //                 ),
//             //                 Text(
//             //                   "Electronics > Audio",
//             //                   style: TextStyle(fontSize: 12, color: Colors.grey),
//             //                 ),
//             //               ],
//             //             ),
//             //           ),
//             //
//             //           const SizedBox(width: 10),
//             //
//             //           const Text(
//             //             "\$129",
//             //             style: TextStyle(fontWeight: FontWeight.bold),
//             //           ),
//             //
//             //           const SizedBox(width: 20),
//             //
//             //           Column(
//             //             children: const [
//             //               Text("45", style: TextStyle(fontWeight: FontWeight.bold)),
//             //               Text("in Stock", style: TextStyle(fontSize: 11)),
//             //             ],
//             //           ),
//             //           SizedBox(width:5)
//             //
//             //         ],
//             //       ),
//             //
//             //     ],
//             //   ),
//             // ),
//             Expanded(
//               child: ListView.builder(
//
//                 itemCount: products.length,
//
//                 itemBuilder: (context,index){
//
//                   final product = products[index];
//
//                   return Card(
//
//                     child: Padding(
//                       padding: const EdgeInsets.all(10),
//
//                       child: Row(
//                         children: [
//
//                           ClipRRect(
//                             borderRadius: BorderRadius.circular(8),
//
//                             child: Image.asset(
//                               product.image,
//                               width: 50,
//                               height: 50,
//                               fit: BoxFit.cover,
//                             ),
//                           ),
//
//                           const SizedBox(width:10),
//
//                           Expanded(
//                             child: Column(
//                               crossAxisAlignment: CrossAxisAlignment.start,
//                               children: [
//
//                                 Text(
//                                   product.name,
//                                   style: TextStyle(fontWeight: FontWeight.bold),
//                                 ),
//
//                                 Text(
//                                   product.category,
//                                   style: TextStyle(
//                                       fontSize: 12,
//                                       color: Colors.grey),
//                                 ),
//
//                               ],
//                             ),
//                           ),
//
//                           Text(
//                             "\$${product.price}",
//                             style: TextStyle(fontWeight: FontWeight.bold),
//                           ),
//
//                           const SizedBox(width:20),
//
//                           Column(
//                             children: [
//
//                               Text(
//                                 "${product.stock}",
//                                 style: TextStyle(fontWeight: FontWeight.bold),
//                               ),
//
//                               Text(
//                                 "in Stock",
//                                 style: TextStyle(fontSize:11),
//                               )
//
//                             ],
//                           ),
//
//                           const SizedBox(width:10),
//
//                           /// EDIT BUTTON
//                           IconButton(
//                             icon: Icon(Icons.edit,color: Colors.blue),
//
//                             onPressed: () {
//
//                               nameController.text = product.name;
//                               categoryController.text = product.category;
//                               priceController.text = product.price.toString();
//                               stockController.text = product.stock.toString();
//
//                               showDialog(
//                                 context: context,
//                                 builder: (context){
//
//                                   return AlertDialog(
//
//                                     title: Text("Edit Product"),
//
//                                     content: Column(
//                                       mainAxisSize: MainAxisSize.min,
//                                       children: [
//
//                                         TextField(
//                                           controller: nameController,
//                                         ),
//
//                                         TextField(
//                                           controller: categoryController,
//                                         ),
//
//                                         TextField(
//                                           controller: priceController,
//                                         ),
//
//                                         TextField(
//                                           controller: stockController,
//                                         ),
//
//                                       ],
//                                     ),
//
//                                     actions: [
//
//                                       ElevatedButton(
//
//                                         onPressed: (){
//
//                                           setState(() {
//
//                                             products[index] = ProductModel(
//                                               name: nameController.text,
//                                               category: categoryController.text,
//                                               image: product.image,
//                                               price: double.parse(priceController.text),
//                                               stock: int.parse(stockController.text),
//                                             );
//
//                                           });
//
//                                           Navigator.pop(context);
//
//                                         },
//
//                                         child: Text("Update"),
//                                       )
//
//                                     ],
//
//                                   );
//
//                                 },
//                               );
//
//                             },
//                           ),
//
//                           /// DELETE BUTTON
//                           IconButton(
//                             icon: Icon(Icons.delete,color: Colors.red),
//
//                             onPressed: (){
//
//                               setState(() {
//                                 products.removeAt(index);
//                               });
//
//                             },
//                           ),
//
//                         ],
//                       ),
//                     ),
//
//                   );
//
//                 },
//
//               ),
//             )
//
//           ],
//         ),
//
//         ),
//       )
//     );
//   }
// }
//
// class ProductModel {
//
//   String name;
//   String category;
//   String image;
//   double price;
//   int stock;
//
//   ProductModel({
//     required this.name,
//     required this.category,
//     required this.image,
//     required this.price,
//     required this.stock,
//   });
// }
//
// /*
//
// class Product {
//
//   String id;
//   String name;
//   String category;
//   String subcategory;
//   double price;
//   int stock;
//   String image;
//   bool status;
//
//   Product({
//     required this.id,
//     required this.name,
//     required this.category,
//     required this.subcategory,
//     required this.price,
//     required this.stock,
//     required this.image,
//     required this.status,
//   });
//
//   factory Product.fromJson(Map<String,dynamic> json){
//
//     return Product(
//       id: json['_id'],
//       name: json['name'],
//       category: json['category'],
//       subcategory: json['subcategory'],
//       price: json['price'].toDouble(),
//       stock: json['stock'],
//       image: json['image'],
//       status: json['status'],
//     );
//
//   }
//
// }*/
