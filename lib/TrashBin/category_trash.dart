// import 'dart:io';
//
// import 'package:eckart_clone/admin/subCategories_page.dart';
// import 'package:flutter/material.dart';
// import 'package:image_picker/image_picker.dart';
//
// class Categorypage extends StatefulWidget {
//   @override
//   State<Categorypage> createState() => _CategorypageState();
// }
//
// class _CategorypageState extends State<Categorypage> {
//
//   // Map<String, List<String>> categories = {
//   //
//   // "Men": [
//   // "Shirt",
//   // "Jeans",
//   // "Formal",
//   // "Lower",
//   // "Under Garments"
//   // ],
//   //
//   // "Women": [
//   // "Jeans",
//   // "Top",
//   // "Kurti",
//   // "Suit"
//   // ],
//   //
//   // "Kids": []
//   //
//   // };
//   final List<CategoryModel> categories = [
//     CategoryModel(
//       name: "Men",
//       subCategories: [
//         "T-Shirt",
//         "Shirt",
//         "Pants",
//         "Lower",
//         "Jacket",
//         "Shoes"
//       ],
//     ),
//     CategoryModel(
//       name: "Women",
//       subCategories: [
//         "Dress",
//         "Top",
//         "Jeans",
//         "Kurti",
//         "Skirt",
//         "Heels"
//       ],
//     ),
//     CategoryModel(
//       name: "Kids",
//       subCategories: [
//         "T-Shirt",
//         "Shorts",
//         "Frock",
//         "School Wear",
//         "Shoes"
//       ],
//     ),
//   ];
  // List<CategoryModel> categori = [
  //
  //   CategoryModel(
  //       name: "Men",
  //       image: "assets/images/earbuds.jpeg",
  //       isActive: true,
  //       subCount: 5
  //   ),
  //
  //   CategoryModel(
  //       name: "Women",
  //       image: "assets/images/earbuds.jpeg",
  //       isActive: true,
  //       subCount: 4
  //   ),
  //
  //   CategoryModel(
  //       name: "Kids",
  //       image: "assets/images/earbuds.jpeg",
  //       isActive: false,
  //       subCount: 0
  //   )
  //
  // ];

  // @override
  // Widget build(BuildContext context) {
  //   TextEditingController nameController = TextEditingController();
  //   String? imagePath;
  //   bool status = true;

    // return Scaffold(
    //   backgroundColor: Color(0xffE5f3f3),
    //   appBar: AppBar(backgroundColor: Color(0xffE5f3f3),titleSpacing: 1,title: Text("STORE ADMIN"),),
    //   body: SafeArea(
    //     child: Padding(
    //       padding: const EdgeInsets.symmetric(horizontal: 12),
    //       child: SingleChildScrollView(
    //         child: Column(
    //           children: [
    //             const SizedBox(height: 20),
    //
    //             const Align(
    //               alignment: Alignment.centerLeft,
    //               child: Text(
    //                 "MANAGE CATEGORY",
    //                 style: TextStyle(
    //                   letterSpacing: 1,
    //                   fontSize: 15,
    //                   fontWeight: FontWeight.bold,
    //                 ),
    //               ),
    //             ),
    //
    //             const SizedBox(height: 20),
    //             Row(
    //               children: [
    //                 SizedBox(
    //                   width: MediaQuery.of(context).size.width * 0.6,
    //                   child: TextField(
    //                     decoration: InputDecoration(
    //                       hintText: "Search Category...",
    //                       hintStyle: const TextStyle(fontSize: 14),
    //                       filled: true,
    //                       fillColor: Colors.white,
    //                       visualDensity: VisualDensity(
    //                         horizontal: 0,
    //                         vertical: -3,
    //                       ),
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
    //                     showDialog(
    //                       context: context,
    //                       builder: (context) {
    //
    //                         return StatefulBuilder(
    //                           builder: (context,setStateDialog){
    //
    //                             return AlertDialog(
    //
    //                               title: Text("Add Category"),
    //
    //                               content: Column(
    //                                 mainAxisSize: MainAxisSize.min,
    //                                 children: [
    //
    //                                   /// CATEGORY NAME
    //                                   TextField(
    //                                     controller: nameController,
    //                                     decoration: InputDecoration(
    //                                         hintText: "Category Name"
    //                                     ),
    //                                   ),
    //
    //                                   SizedBox(height: 10),
    //
    //                                   /// IMAGE PICKER
    //                                   GestureDetector(
    //
    //                                     onTap: () async {
    //
    //                                       final picker = ImagePicker();
    //
    //                                       final XFile? image =
    //                                       await picker.pickImage(
    //                                           source: ImageSource.gallery);
    //
    //                                       if(image != null){
    //
    //                                         setStateDialog(() {
    //                                           imagePath = image.path;
    //                                         });
    //
    //                                       }
    //
    //                                     },
    //
    //                                     child: Container(
    //
    //                                       height: 100,
    //                                       width: 100,
    //
    //                                       decoration: BoxDecoration(
    //                                         borderRadius:
    //                                         BorderRadius.circular(10),
    //                                         color: Colors.grey[200],
    //                                       ),
    //
    //                                       child: imagePath == null
    //                                           ? Icon(Icons.add_a_photo)
    //                                           : Image.file(
    //                                         File(imagePath!),
    //                                         fit: BoxFit.cover,
    //                                       ),
    //
    //                                     ),
    //
    //                                   ),
    //
    //                                   SizedBox(height: 10),
    //
    //                                   /// STATUS SWITCH
    //                                   Row(
    //                                     mainAxisAlignment:
    //                                     MainAxisAlignment.spaceBetween,
    //                                     children: [
    //
    //                                       Text("Status"),
    //
    //                                       Switch(
    //
    //                                         value: status,
    //
    //                                         onChanged: (value){
    //
    //                                           setStateDialog(() {
    //                                             status = value;
    //                                           });
    //
    //                                         },
    //
    //                                       )
    //
    //                                     ],
    //                                   )
    //
    //                                 ],
    //                               ),
    //
    //                               actions: [
    //
    //                                 ElevatedButton(
    //
    //                                   onPressed: () {
    //
    //                                     if(nameController.text.isEmpty) return;
    //
    //                                     setState(() {
    //
    //                                       categori.add(
    //
    //                                         CategoryModel(
    //
    //                                           name: nameController.text,
    //
    //                                           image: imagePath ??
    //                                               "assets/images/earbuds.jpeg",
    //
    //                                           isActive: status,
    //
    //                                           subCount: 0,
    //
    //                                         ),
    //
    //                                       );
    //
    //                                     });
    //
    //                                     nameController.clear();
    //                                     imagePath = null;
    //                                     status = true;
    //
    //                                     Navigator.pop(context);
    //
    //                                   },
    //
    //                                   child: Text("Add"),
    //
    //                                 )
    //
    //                               ],
    //
    //                             );
    //
    //                           },
    //                         );
    //
    //                       },
    //                     );
    //                   },
    //                   style: ElevatedButton.styleFrom(
    //                     backgroundColor: Color(0xff1f5e6d),
    //                     foregroundColor: Colors.white,
    //                     shape: RoundedRectangleBorder(
    //                       borderRadius: BorderRadiusGeometry.circular(10),
    //                     ),
    //                       visualDensity: VisualDensity(horizontal: -3,vertical: -1)
    //                   ),
    //                   child: Text("+  Add New"),
    //                 ),
    //
    //
    //               ],
    //             ),
    //             // Container(
    //             //   margin: const EdgeInsets.symmetric(vertical: 6),
    //             //   padding: const EdgeInsets.all(10),
    //             //   decoration: BoxDecoration(
    //             //     color: Colors.white,
    //             //     borderRadius: BorderRadius.circular(10),
    //             //   ),
    //             //   child: Row(
    //             //     children: [
    //             //
    //             //       // Product Image
    //             //       ClipRRect(
    //             //         borderRadius: BorderRadius.circular(8),
    //             //         child: Image.network(
    //             //           "https://via.placeholder.com/50",
    //             //           width: 50,
    //             //           height: 50,
    //             //           fit: BoxFit.cover,
    //             //         ),
    //             //       ),
    //             //
    //             //       const SizedBox(width: 10),
    //             //
    //             //       // Item Name + Category
    //             //       Expanded(
    //             //         child: Column(
    //             //           crossAxisAlignment: CrossAxisAlignment.start,
    //             //           children: const [
    //             //             Text(
    //             //               "Wireless Earbuds Pro",
    //             //               style: TextStyle(
    //             //                 fontWeight: FontWeight.bold,
    //             //                 fontSize: 14,
    //             //               ),
    //             //             ),
    //             //             SizedBox(height: 3),
    //             //             Text(
    //             //               "Electronics > Audio",
    //             //               style: TextStyle(
    //             //                 fontSize: 12,
    //             //                 color: Colors.grey,
    //             //               ),
    //             //             ),
    //             //           ],
    //             //         ),
    //             //       ),
    //             //
    //             //       // Price
    //             //       Column(
    //             //         children: const [
    //             //           Text(
    //             //             "\$129.00",
    //             //             style: TextStyle(
    //             //               fontWeight: FontWeight.bold,
    //             //               fontSize: 14,
    //             //             ),
    //             //           ),
    //             //         ],
    //             //       ),
    //             //
    //             //       const SizedBox(width: 20),
    //             //
    //             //       // Stock
    //             //       Column(
    //             //         children: const [
    //             //           Text(
    //             //             "45",
    //             //             style: TextStyle(
    //             //               fontWeight: FontWeight.bold,
    //             //             ),
    //             //           ),
    //             //           Text(
    //             //             "in Stock",
    //             //             style: TextStyle(
    //             //               fontSize: 11,
    //             //               color: Colors.grey,
    //             //             ),
    //             //           ),
    //             //         ],
    //             //       ),
    //             //     ],
    //             //   ),
    //             // )
    //             Container(
    //               color: Color(0xffE5f3f3),
    //
    //               child: Column(
    //                 children: [
    //                   SizedBox(height: 4),
    //                   Row(
    //                     children: [
    //                       SizedBox(width: 100),
    //                       Text(
    //                         "Items",
    //                         style: TextStyle(fontWeight: FontWeight.bold),
    //                       ),
    //                       SizedBox(width: 170),
    //                       Text(
    //                         "Status",
    //                         style: TextStyle(fontWeight: FontWeight.bold),
    //                       ),
    //                       // Text("Price",style: TextStyle(fontWeight:FontWeight.bold)),
    //                       // SizedBox(width: 20),
    //                       // Text("Stock",style: TextStyle(fontWeight:FontWeight.bold)),
    //                     ],
    //                   ),
    //                 ],
    //               ),
    //             ),
    //             Card(
    //               child: Column(
    //                 children: [
    //                   Row(
    //                     children: [
    //                       ClipRRect(
    //                         borderRadius: BorderRadius.circular(8),
    //                         child: Image.asset(
    //                           "assets/images/earbuds.jpeg",
    //                           width: 50,
    //                           height: 50,
    //                           fit: BoxFit.cover,
    //                         ),
    //                       ),
    //
    //                       const SizedBox(width: 10),
    //
    //                       Expanded(
    //                         child: Column(
    //                           crossAxisAlignment: CrossAxisAlignment.start,
    //                           children: const [
    //                             Text(
    //                               "Wireless Earbuds Pro",
    //                               style: TextStyle(fontWeight: FontWeight.bold),
    //                             ),
    //                             Text(
    //                               "Electronics > Audio",
    //                               style: TextStyle(
    //                                 fontSize: 12,
    //                                 color: Colors.grey,
    //                               ),
    //                             ),
    //                           ],
    //                         ),
    //                       ),
    //
    //                       const SizedBox(width: 50),
    //                       const Text(
    //                         "Active",
    //                         style: TextStyle(color: Colors.green),
    //                       ),
    //                       SizedBox(width: 15),
    //                     ],
    //                   ),
    //                   Divider(thickness: 1, color: Colors.grey),
    //
    //                   Row(
    //                     children: [
    //                       ClipRRect(
    //                         borderRadius: BorderRadius.circular(8),
    //                         child: Image.asset(
    //                           "assets/images/earbuds.jpeg",
    //                           width: 50,
    //                           height: 50,
    //                           fit: BoxFit.cover,
    //                         ),
    //                       ),
    //
    //                       const SizedBox(width: 10),
    //
    //                       Expanded(
    //                         child: Column(
    //                           crossAxisAlignment: CrossAxisAlignment.start,
    //                           children: const [
    //                             Text(
    //                               "Wireless Earbuds Pro",
    //                               style: TextStyle(fontWeight: FontWeight.bold),
    //                             ),
    //                             Text(
    //                               "Electronics > Audio",
    //                               style: TextStyle(
    //                                 fontSize: 12,
    //                                 color: Colors.grey,
    //                               ),
    //                             ),
    //                           ],
    //                         ),
    //                       ),
    //
    //                       const SizedBox(width: 50),
    //                       const Text(
    //                         "InActive",
    //                         style: TextStyle(color: Colors.red),
    //                       ),
    //                       SizedBox(width: 15),
    //                     ],
    //                   ),
    //                   Divider(thickness: 1, color: Colors.grey),
    //
    //                   Row(
    //                     children: [
    //                       ClipRRect(
    //                         borderRadius: BorderRadius.circular(8),
    //                         child: Image.asset(
    //                           "assets/images/earbuds.jpeg",
    //                           width: 50,
    //                           height: 50,
    //                           fit: BoxFit.cover,
    //                         ),
    //                       ),
    //
    //                       const SizedBox(width: 10),
    //
    //                       Expanded(
    //                         child: Column(
    //                           crossAxisAlignment: CrossAxisAlignment.start,
    //                           children: const [
    //                             Text(
    //                               "Wireless Earbuds Pro",
    //                               style: TextStyle(fontWeight: FontWeight.bold),
    //                             ),
    //                             Text(
    //                               "Electronics > Audio",
    //                               style: TextStyle(
    //                                 fontSize: 12,
    //                                 color: Colors.grey,
    //                               ),
    //                             ),
    //                           ],
    //                         ),
    //                       ),
    //
    //                       const SizedBox(width: 50),
    //                       const Text(
    //                         "Active",
    //                         style: TextStyle(color: Colors.green),
    //                       ),
    //                       SizedBox(width: 15),
    //                     ],
    //                   ),
    //                 ],
    //               ),
    //             ),
    //             // Column(
    //             //   children: [
    //             //     SizedBox(height: 25),
    //             //     Row(
    //             //       children: [
    //             //         SizedBox(width: 5),
    //             //         Text(
    //             //           "CATEGORIES",
    //             //           style: TextStyle(
    //             //             letterSpacing: 1,
    //             //             fontSize: 18,
    //             //             fontWeight: FontWeight.bold,
    //             //           ),
    //             //         ),
    //             //       ],
    //             //     ),
    //             //     Card(
    //             //       color: Colors.white,
    //             //       child: Column(
    //             //         children: [
    //             //           Row(
    //             //             children: [
    //             //               SizedBox(width: 1),
    //             //               ClipRRect(
    //             //                 borderRadius: BorderRadius.circular(10),
    //             //                 child: Image.asset(
    //             //                   "assets/images/earbuds.jpeg",
    //             //                   width: 50,
    //             //                   height: 50,
    //             //                   fit: BoxFit.cover,
    //             //                 ),
    //             //               ),
    //             //               SizedBox(width: 5),
    //             //               Column(
    //             //                 children: [
    //             //                   Text(
    //             //                     "Electronics",
    //             //                     style: TextStyle(fontWeight: FontWeight.bold),
    //             //                   ),
    //             //                   Text(
    //             //                     "4 Subcats",
    //             //                     style: TextStyle(
    //             //                       color: Colors.grey,
    //             //                       fontSize: 12,
    //             //                     ),
    //             //                   ),
    //             //                 ],
    //             //               ),
    //             //               SizedBox(width: 135),
    //             //               Container(height:40, width:40,child: IconButton(onPressed: (){}, icon: Icon(Icons.edit,color: Colors.white,)),decoration: BoxDecoration(color: const Color(0xff1f5e6d),borderRadius: BorderRadius.circular(10)),),
    //             //               SizedBox(width: 10),
    //             //               Container(height:40, width:40,child: IconButton(onPressed: (){}, icon: Icon(Icons.delete_outlined,color: Colors.white,)),decoration: BoxDecoration(color:Colors.red,borderRadius: BorderRadius.circular(10)),),
    //             //
    //             //             ],
    //             //           ),
    //             //         ],
    //             //       ),
    //           Column(
    //             children: [
    //
    //               SizedBox(height: 25),
    //
    //               Row(
    //                 children: [
    //                   SizedBox(width: 5),
    //                   Text(
    //                     "CATEGORIES",
    //                     style: TextStyle(
    //                       letterSpacing: 1,
    //                       fontSize: 18,
    //                       fontWeight: FontWeight.bold,
    //                     ),
    //                   ),
    //                 ],
    //               ),
    //
    //               SizedBox(height: 10),
    //           //
    //           //     Column(
    //           //       children: categories.entries.map((entry) {
    //           //
    //           //         String categoryName = entry.key;
    //           //         List items = entry.value;
    //           //
    //           //         bool isActive = items.isNotEmpty;
    //           //
    //           //         return Card(
    //           //           color: Colors.white,
    //           //           margin: EdgeInsets.symmetric(vertical: 6),
    //           //
    //           //           child: Padding(
    //           //             padding: const EdgeInsets.all(10),
    //           //
    //           //             child: Row(
    //           //
    //           //               children: [
    //           //
    //           //                 ClipRRect(
    //           //                   borderRadius: BorderRadius.circular(10),
    //           //
    //           //                   child: Image.asset(
    //           //                     "assets/images/earbuds.jpeg",
    //           //                     width: 50,
    //           //                     height: 50,
    //           //                     fit: BoxFit.cover,
    //           //                   ),
    //           //                 ),
    //           //
    //           //                 SizedBox(width: 10),
    //           //
    //           //                 Expanded(
    //           //                   child: Column(
    //           //                     crossAxisAlignment: CrossAxisAlignment.start,
    //           //                     children: [
    //           //
    //           //                       Text(
    //           //                         categoryName,
    //           //                         style: TextStyle(
    //           //                             fontWeight: FontWeight.bold),
    //           //                       ),
    //           //
    //           //                       Text(
    //           //                         "${items.length} Subcats",
    //           //                         style: TextStyle(
    //           //                           color: Colors.grey,
    //           //                           fontSize: 12,
    //           //                         ),
    //           //                       )
    //           //
    //           //                     ],
    //           //                   ),
    //           //                 ),
    //           //
    //           //                 /// STATUS
    //           //                 Container(
    //           //                   padding: EdgeInsets.symmetric(
    //           //                       horizontal: 10,
    //           //                       vertical: 5),
    //           //
    //           //                   decoration: BoxDecoration(
    //           //                     color: isActive
    //           //                         ? Colors.green
    //           //                         : Colors.red,
    //           //
    //           //                     borderRadius:
    //           //                     BorderRadius.circular(8),
    //           //                   ),
    //           //
    //           //                   child: Text(
    //           //                     isActive
    //           //                         ? "Active"
    //           //                         : "Inactive",
    //           //
    //           //                     style: TextStyle(
    //           //                         color: Colors.white,
    //           //                         fontSize: 12),
    //           //                   ),
    //           //                 ),
    //           //
    //           //                 SizedBox(width: 10),
    //           //
    //           //                 /// EDIT BUTTON
    //           //                 Container(
    //           //                   height: 40,
    //           //                   width: 40,
    //           //
    //           //                   decoration: BoxDecoration(
    //           //                     color: Color(0xff1f5e6d),
    //           //                     borderRadius:
    //           //                     BorderRadius.circular(10),
    //           //                   ),
    //           //
    //           //                   child: IconButton(
    //           //                     onPressed: () {},
    //           //                     icon: Icon(Icons.edit,
    //           //                         color: Colors.white),
    //           //                   ),
    //           //                 ),
    //           //
    //           //                 SizedBox(width: 10),
    //           //
    //           //                 /// DELETE BUTTON
    //           //                 Container(
    //           //                   height: 40,
    //           //                   width: 40,
    //           //
    //           //                   decoration: BoxDecoration(
    //           //                     color: Colors.red,
    //           //                     borderRadius:
    //           //                     BorderRadius.circular(10),
    //           //                   ),
    //           //
    //           //                   child: IconButton(
    //           //                     onPressed: () {},
    //           //                     icon: Icon(Icons.delete_outlined,
    //           //                         color: Colors.white),
    //           //                   ),
    //           //                 ),
    //           //
    //           //               ],
    //           //
    //           //             ),
    //           //           ),
    //           //         );
    //           //
    //           //       }).toList(),
    //           //     )
    //           //
    //           //   ],
    //           // )
    //               Column(
    //                 children: categori.map((cat){
    //
    //                   return Card(
    //
    //                     child: Padding(
    //                       padding: EdgeInsets.all(10),
    //
    //                       child: Row(
    //
    //                         children: [
    //
    //                           ClipRRect(
    //                             borderRadius: BorderRadius.circular(10),
    //
    //                             child: cat.image.contains("assets")
    //                                 ? Image.asset(
    //                               cat.image,
    //                               width: 50,
    //                               height: 50,
    //                               fit: BoxFit.cover,
    //                             )
    //                                 : Image.file(
    //                               File(cat.image),
    //                               width: 50,
    //                               height: 50,
    //                               fit: BoxFit.cover,
    //                             ),
    //                           ),
    //
    //                           SizedBox(width:10),
    //
    //                           Expanded(
    //                             child: Column(
    //                               crossAxisAlignment:
    //                               CrossAxisAlignment.start,
    //                               children: [
    //
    //                                 Text(
    //                                   cat.name,
    //                                   style: TextStyle(
    //                                       fontWeight: FontWeight.bold),
    //                                 ),
    //
    //                                 Text(
    //                                   "${cat.subCount} Subcats",
    //                                   style: TextStyle(
    //                                       fontSize: 12,
    //                                       color: Colors.grey),
    //                                 )
    //
    //                               ],
    //                             ),
    //                           ),
    //
    //                           Text(
    //                             cat.isActive
    //                                 ? "Active"
    //                                 : "Inactive",
    //
    //                             style: TextStyle(
    //                               color: cat.isActive
    //                                   ? Colors.green
    //                                   : Colors.red,
    //                               fontWeight: FontWeight.bold,
    //                             ),
    //
    //                           )
    //
    //                         ],
    //
    //                       ),
    //
    //                     ),
    //
    //                   );
    //
    //                 }).toList(),
    //               )
    //           ],
    //         ),
    //         ]
    //       ),
    //     ),
    //     ),
    //   ),
    // );