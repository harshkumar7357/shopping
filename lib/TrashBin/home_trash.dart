// This is the list
// List<String> itemNames = [
//   "All Categories",
//   "Kurtis & Dresses",
//   "Saree",
//   "Western Wear",
//   "Home",
//   "Kids",
//   "Beauty",
//   "Footwear",
//   "Kitchen Utilities",
//   "Men Fashion",
//   "Women Fashion",
//   "Mobile",
//   "Jewellery",
//   "Stationery",
//   "Bags & Accessories",
//   "Furniture",
//   "Healthcare",
//   "Sports % Fitness",
//   "Electronics",
//   "Books",
//   "Car & Bikes",
//   "Mall",
//   "Grocery",
//   "Cases",
//   "Gold",
// ];

// List<Product> get filteredProducts {
//   List<Product> temp = [...products];

// Category filter
//   if (selectedCategory.isNotEmpty) {
//     // temp = temp.where((p) => p.category == selectedCategory).toList();
//     temp = temp.where((p) => p.category.contains(selectedCategory)).toList();
//   }
//
//   // Gender filter
//   // if (selectedGender.isNotEmpty) {
//   //   temp = temp.where((p) => p.gender == selectedGender).toList();
//   // }
//   if (selectedGender.isNotEmpty) {
//     temp = temp.where((p) =>
//     p.gender == selectedGender ||
//         p.gender == "Unisex" ||
//         p.gender == "Men & Women").toList();
//   }
//
//   // Sorting
//   if (selectedSort == "Price Low to High") {
//     temp.sort((a, b) => a.price.compareTo(b.price));
//   } else if (selectedSort == "Price High to Low") {
//     temp.sort((a, b) => b.price.compareTo(a.price));
//   }
//
//   return temp;
// }

// Category list
// Category(
//   name: "Kurtis & Dresses",
//   image: "https://images.unsplash.com/photo-1708534419572-6e6614a53ca1?w",
// ),
// Category(
//   name: "Saree",
//   image: "https://images.unsplash.com/photo-1610030469983-98e550d6193c?w",
// ),
// Category(
//   name: "Western Wear",
//   image: "https://images.unsplash.com/photo-1496747611176-843222e1e57c",
// ),
// Category(
//   name: "Home",
//   image: "https://images.unsplash.com/photo-1505691938895-1758d7feb511",
// ),

// Category(
//   name: "Beauty",
//   image: "https://images.unsplash.com/photo-1522335789203-aabd1fc54bc9",
// ),
// Category(
//   name: "Footwear",
//   image: "https://images.unsplash.com/photo-1549298916-b41d501d3772",
// ),
// Category(
//   name: "Kitchen Utilities",
//   image: "https://images.unsplash.com/photo-1586201375761-83865001e31c",
// ),
// Category(
//   name: "Mobile",
//   image: "https://images.unsplash.com/photo-1511707171634-5f897ff02aa9",
// ),
// Category(
//   name: "Jewellery",
//   image: "https://images.unsplash.com/photo-1515562141207-7a88fb7ce338",
// ),
// Category(
//   name: "Stationery",
//   image: "https://images.unsplash.com/photo-1492724441997-5dc865305da7",
// ),
// Category(
//   name: "Bags & Accessories",
//   image: "https://images.unsplash.com/photo-1590874103328-eac38a683ce7",
// ),
// Category(
//   name: "Furniture",
//   image: "https://images.unsplash.com/photo-1503602642458-232111445657",
// ),
// Category(
//   name: "Healthcare",
//   image:
//       "https://plus.unsplash.com/premium_photo-1673953509975-576678fa6710?w",
// ),
// Category(
//   name: "Sports & Fitness",
//   image: "https://images.unsplash.com/photo-1517836357463-d25dfeac3438",
// ),
// Category(
//   name: "Electronics",
//   image: "https://images.unsplash.com/photo-1519389950473-47ba0277781c",
// ),
// Category(
//   name: "Books",
//   image: "https://images.unsplash.com/photo-1512820790803-83ca734da794",
// ),
// Category(
//   name: "Car & Bikes",
//   image: "https://images.unsplash.com/photo-1503376780353-7e6692767b70",
// ),
// Category(
//   name: "Mall",
//   image: "https://images.unsplash.com/photo-1519567241046-7f570eee3ce6",
// ),
// Category(
//   name: "Grocery",
//   image: "https://images.unsplash.com/photo-1542838132-92c53300491e",
// ),
// Category(
//   name: "Cases",
//   image: "https://images.unsplash.com/photo-1628489481436-e8cb20576a9b?w",
// ),
// Category(
//   name: "Gold",
//   image: "https://images.unsplash.com/photo-1610375461246-83df859d849d",
// ),

//  This is filter Sheet


// void _openFilterSheet(String type) {
//   showModalBottomSheet(
//     context: context,
//     isScrollControlled: true,
//     shape: RoundedRectangleBorder(
//       borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
//     ),
//     builder: (context) {
//       return _buildFilterContent(type);
//     },
//   );
// }
//
// Widget _buildFilterContent(String type) {
//   return StatefulBuilder(
//     builder: (context, setModalState) {
//       String? selectedOption ;
//
//       List<String> options = [];
//
//       if (type == "Sort") {
//         options = ["Price Low to High", "Price High to Low", "Newest"];
//       } else if (type == "Gender") {
//         options = ["Men", "Women", "Kids"];
//       } else if (type == "Category") {
//         options = ["Fashion", "Electronics", "Home"];
//       } else {
//         options = ["Discount", "Brand", "Rating"];
//       }
//
//       return Padding(
//         padding: EdgeInsets.all(16),
//         child: Column(
//           mainAxisSize: MainAxisSize.min,
//           children: [
//             Text(
//               type,
//               style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
//             ),
//
//             SizedBox(height: 20),
//
//             ...options.map((option) {
//               return RadioListTile<String>(
//                 title: Text(option,style: TextStyle(color:Colors.black,fontWeight: FontWeight.w600),),
//                 value: option,
//                 groupValue: selectedOption,
//                 onChanged: (String? value) {
//                   setModalState(() {
//                     selectedOption = value;
//                   });
//                 },
//               );
//             }),
//
//             SizedBox(height: 10),
//
//             // ElevatedButton(
//             //   onPressed: () {
//             //     if (kDebugMode) {
//             //       print("Applied: $selectedOption");
//             //     }
//             //
//             //     Navigator.pop(context);
//             //   },
//             //   child: Text("Apply"),
//             // ),
//             ElevatedButton(
//               style: ElevatedButton.styleFrom(
//                   foregroundColor: Colors.white,
//                   backgroundColor: Colors.black,
//                   elevation: 12,
//                   shape: RoundedRectangleBorder(
//                       borderRadius: BorderRadius.circular(10)),
//                   padding: EdgeInsets.symmetric(
//                       horizontal: 140, vertical: 15),
//                 shadowColor: Colors.pink.shade900,
//               ),
//               onPressed: () {
//                 setState(() {
//                   if (type == "Sort") {
//                     selectedSort = selectedOption!;
//                   } else if (type == "Gender") {
//                     selectedGender = selectedOption!;
//                   } else if (type == "Category") {
//                     selectedCategory = selectedOption!;
//                   }
//                 });
//
//                 Navigator.pop(context);
//               },
//               child: Text("Apply",),
//             ),
//             SizedBox(height: 20),
//           ],
//         ),
//       );
//     },
//   );
// }


//  This is slider buy Carousel

//
// Widget buildCarousel(){
//   return Column(
//     children: [
//       CarouselSlider(
//           options: CarouselOptions(
//         height:180,
//         autoPlay: true,
//         enlargeCenterPage: true,
//         viewportFraction: 0.9,
//             onPageChanged: (index,reason)
//             {
//               setState(() {
//                 _current = index;
//               });
//             }
//
//       ),
//         items: imgList.map((item)
//         {
//           return ClipRRect(
//             borderRadius:BorderRadius.circular(10),
//             child: Image.network(item,fit: BoxFit.cover,width:double.infinity,),
//           );
//         }).toList(),
//       ),
//       Row(
//         mainAxisAlignment: MainAxisAlignment.center,
//         children:imgList.asMap().entries.map((entry){
//           return Container(
//             width:8,
//             height:8,
//             margin: EdgeInsets.symmetric(horizontal: 4,vertical: 6),
//             decoration: BoxDecoration(
//               shape: BoxShape.circle,
//               color: _current == entry.key ? Colors.black : Colors.grey,
//
//             ),
//           );
//
//         }
//         ).toList(),
//       )
//     ],
//   );
// }


// This is categories Grid


// SizedBox(
//   height: 170,
//   child: GridView.builder(
//     scrollDirection: Axis.horizontal,
//     itemCount: categories.length,
//     gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
//       crossAxisCount: 2,
//       mainAxisSpacing: 10,
//       crossAxisSpacing: 15,
//       childAspectRatio: 0.9,
//     ),
//     itemBuilder: (context, index) {
//       return Column(
//         children: [
//           Container(
//             height: 60,
//             width: 60,
//             decoration: BoxDecoration(
//               shape: BoxShape.circle,
//               image: DecorationImage(
//                 image: NetworkImage(categories[index].image),
//                 fit: BoxFit.cover,
//               ),
//             ),
//           ),
//           SizedBox(height: 5),
//           SizedBox(
//             width: 70,
//             child: Text(
//               categories[index].name,
//               style: TextStyle(fontSize: 10),
//               textAlign: TextAlign.center,
//               maxLines: 2,
//               overflow: TextOverflow.ellipsis,
//             ),
//           ),
//         ],
//       );
//     },
//   ),


// This code is not Identified
// SizedBox(
//   height: 350,
//   child: Row(
//     mainAxisAlignment: MainAxisAlignment.start,
//     children: [
//       Container(width: 95, height: 300, color: Colors.grey),
//       Container(width: 84, height: 300, color: Colors.grey),
//     ],
//   ),
// ),
// SizedBox(
//     height: 90,
//   child:ListView.builder(
//       scrollDirection: Axis.horizontal,
//       itemCount: 30,
//       shrinkWrap: true,
//       itemBuilder: (context, index){
//         return Padding(
//             padding: const EdgeInsets.symmetric(horizontal: 8),
//         child:Column(children: [
//           CircleAvatar(
//             radius: 30,
//             backgroundColor: Colors.pink.shade100,
//             child: Icon(Icons.shopping_bag, color: Colors.pink),
//
//           ),SizedBox(height:5),
//           Text("Category",style: TextStyle(fontSize: 12))
//         ],)
//         );
//
//       })
// ),



//   Not Identified


// alignment: Alignment.center,
// child: Image.asset(
//   "assets/images/banner1.png",
//   width: double.maxFinite,
//
//   height: 120,
//   fit: BoxFit.cover,
//   filterQuality: FilterQuality.high,

// Text("Big Sale Banner",
//   style: TextStyle(
//       fontSize: 20,
//     fontWeight: FontWeight.bold,
//       color: Colors.white
//   ),
// )
// CachedNetworkImage(
//   cacheManager: widget.cacheManager,
//   imageUrl:
//   ("https://images.unsplash.com/photo-1631270315847-f418bde47ca6?w=900&auto=format&fit=crop&q=60&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxzZWFyY2h8MTZ8fGFkc3xlbnwwfHwwfHx8MA%3D%3D"),
//   width: double.infinity,
//   height: 150,
//   fit: BoxFit.cover,
//   fadeInDuration: const Duration(milliseconds: 400),
//
//   placeholder: (context, url) =>
//       Shimmer.fromColors(
//         baseColor: Colors.grey.shade300,
//         highlightColor: Colors.grey.shade100,
//         child: Container(
//           width: double.infinity,
//           height: 150,
//           color: Colors.white,
//         ),
//       ),
//
//   errorWidget: (context, url, error) =>
//   const Icon(Icons.error),
// ),
// Image.network("https://images.unsplash.com/photo-1631270315847-f418bde47ca6?w=900&auto=format&fit=crop&q=60&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxzZWFyY2h8MTZ8fGFkc3xlbnwwfHwwfHx8MA%3D%3D",filterQuality: FilterQuality.high,fit: BoxFit.fitWidth,)

// child: GridView.builder(
//     shrinkWrap: true,
//     physics: NeverScrollableScrollPhysics(),
//     itemCount: 6,
//     gridDelegate:
//     SliverGridDelegateWithFixedCrossAxisCount(
//       crossAxisCount: 2,
//       childAspectRatio: 0.65,
//       crossAxisSpacing: 5,
//       mainAxisSpacing: 5,
//     ),
//     itemBuilder: (context, index) {
//       return Container(
//         decoration: BoxDecoration(
//           color: Colors.white,
//           borderRadius: BorderRadius.circular(1),
//           boxShadow: [
//             BoxShadow(
//               color: Colors.grey.shade300,
//               blurRadius: 15,
//
//             ),
//           ],
//         ),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             Container(
//               height: 170,
//               decoration: BoxDecoration(
//                 color: Colors.grey.shade300,
//                 borderRadius: BorderRadius.vertical(
//                     top: Radius.circular(1)),
//               ),
//             ),
//             Padding(
//               padding: const EdgeInsets.all(8.0),
//               child: Text(
//                 "Stylish Kurti",
//                 style: TextStyle(fontWeight: FontWeight.bold),
//               ),
//             ),
//             Padding(
//               padding:
//               const EdgeInsets.symmetric(horizontal: 8),
//               child: Text("₹499",
//                   style: TextStyle(
//                       color: Colors.pink,
//                       fontWeight: FontWeight.bold)),
//             )
//           ],
//         ),
//       );
//     }
//       ),


// Cache Images use


// child: CachedNetworkImage(
//   cacheManager: widget.cacheManager,
//   imageUrl: product.image,
//   width: double.infinity,
//   height: 150,
//   fit: BoxFit.cover,
//
//   fadeInDuration: const Duration(
//     milliseconds: 400,
//   ),
//
//   placeholder: (context, url) =>
//       Shimmer.fromColors(
//         baseColor: Colors.grey.shade300,
//         highlightColor: Colors.grey.shade100,
//         child: Container(
//           width: double.infinity,
//           height: 150,
//           color: Colors.white,
//         ),
//       ),
//
//   errorWidget: (context, url, error) =>
//   const Icon(Icons.error),
// ),


// This is the Admin Page

// import 'package:flutter/material.dart';
//
// class AdminPage extends StatefulWidget {
//   const AdminPage({super.key});
//
//   @override
//   State<AdminPage> createState() => _AdminPageState();
// }
//
// class _AdminPageState extends State<AdminPage> {
//   @override
//   Widget build(BuildContext context) {
//
//     return DefaultTabController(
//       length: 3,
//       child: Scaffold(
//         backgroundColor: Color(0xffE5f3f3),
//         appBar: AppBar(
//           backgroundColor: Colors.transparent,
//           title: Text("STORE ADMIN",style: TextStyle(color: Colors.black,fontWeight: FontWeight.bold),),
//           actions: [
//             IconButton(onPressed: (){}, icon: Icon(Icons.search,color: Color(0xff1f5e6d),)),
//             CircleAvatar(backgroundColor: Color(0xff1f5e6d),child: Text("JD",style: TextStyle(color: Colors.white),)
//             ),
//             SizedBox(width: 10,)
//
//           ],
//
//         ),
//         body:SafeArea(
//             child: SingleChildScrollView(
//           child: Column(
//             children: [
//               Padding(padding: EdgeInsets.symmetric(horizontal: 10)),
//               SizedBox(height: 15,),
//               Row(
//                 mainAxisAlignment: MainAxisAlignment.start,
//                 children: [
//                   Text("  Dashboard",style: TextStyle(color: Colors.black,fontWeight: FontWeight.bold,fontSize: 27),)
//                 ],
//               ),
//               const TabBar(
//                 indicatorColor: Color(0xff1f5e6d),
//                 labelColor: Colors.white,
//                 unselectedLabelColor: Colors.black,
//                 tabs: [
//                   Tab(text: "Products"),
//                   Tab(text: "Categories"),
//                   Tab(text: "Subcategories"),
//                 ],
//               ),
//             Expanded(
//               child: TabBarView(
//                 children: [
//                   ProductPage(),
//                   CategoryPage(),
//                   SubCategoryPage(),
//
//             ],
//           ),
//         )
//         ]),
//
//       ),
//     )
//     )
//     );
//   }
// }
// class ProductPage extends StatelessWidget {
//   @override
//   Widget build(BuildContext context) {
//     return Center(
//       child: Text("Products List"),
//     );
//   }
// }
// class CategoryPage extends StatelessWidget {
//   @override
//   Widget build(BuildContext context) {
//     return Center(
//       child: Text("Categories List"),
//     );
//   }
// }
// class SubCategoryPage extends StatelessWidget {
//   @override
//   Widget build(BuildContext context) {
//     return Center(
//       child: Text("Subcategories List"),
//     );
//   }
// }