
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
//         backgroundColor: const Color(0xffE5f3f3),
//
//         appBar: AppBar(
//           backgroundColor: Colors.transparent,
//           elevation: 0,
//           title: const Text(
//             "STORE ADMIN",
//             style: TextStyle(
//               color: Colors.black,
//               fontWeight: FontWeight.bold,
//             ),
//           ),
//           actions: [
//             IconButton(
//               onPressed: () {},
//               icon: const Icon(Icons.search, color: Color(0xff1f5e6d)),
//             ),
//             const CircleAvatar(
//               backgroundColor: Color(0xff1f5e6d),
//               child: Text("JD", style: TextStyle(color: Colors.white)),
//             ),
//             const SizedBox(width: 10),
//           ],
//         ),
//
//         body: SafeArea(
//           child: Column(
//             children: [
//
//               const SizedBox(height: 15),
//
//               const Row(
//                 children: [
//                   SizedBox(width: 10),
//                   Text(
//                     "Dashboard",
//                     style: TextStyle(
//                       color: Colors.black,
//                       fontWeight: FontWeight.bold,
//                       fontSize: 27,
//                     ),
//                   ),
//                 ],
//               ),
//
//               const SizedBox(height: 10),
//
//               Container(
//                 margin: const EdgeInsets.symmetric(horizontal: 10),
//                 decoration: BoxDecoration(
//                   color: Color(0xfff7f1db),
//                   borderRadius: BorderRadius.circular(10),
//                 ),
//                 child: TabBar(
//                   dividerColor: Colors.transparent,
//                   indicatorColor: const Color(0xff1f5e6d),
//                   labelColor: Colors.white,
//                   splashBorderRadius: BorderRadius.circular(10),
//                   splashFactory: InkRipple.splashFactory,
//                   unselectedLabelColor: Colors.black,
//                   indicatorSize: TabBarIndicatorSize.tab,
//                   indicatorPadding: const EdgeInsets.all(1),
//                   padding: const EdgeInsets.all(1),
//                   labelPadding: const EdgeInsets.all(1),
//                 automaticIndicatorColorAdjustment:true,
//                   indicator: BoxDecoration(
//                     color: Color(0xff1f5e6d),
//                     borderRadius: BorderRadius.circular(10)
//                   ),
//                   indicatorWeight: 1,
//
//                   tabs: const [
//
//                     Tab(text: "Categories"),
//                     Tab(text: "Subcategories"),
//                     Tab(text: "Products"),
//                   ],
//                 ),
//               ),
//
//               Expanded(
//                 child: TabBarView(
//                   children: [
//                     Categorypage(),
//                     SubCategorypage(),
//                     Productpage(),
//                   ],
//                 ),
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
//

// body: pages[selectedIndex],
// bottomNavigationBar: Container(
//     margin: const EdgeInsets.all(16),
//     height: 70,
//     decoration: BoxDecoration(
//       color: Colors.white,
//       borderRadius: BorderRadius.circular(25),
//       boxShadow: [
//         BoxShadow(
//           color: Colors.black.withOpacity(.08),
//           blurRadius: 20,
//           spreadRadius: 5,
//         )
//       ],
//     ),
//     child: Row(
//         mainAxisAlignment: MainAxisAlignment.spaceAround,
//         children: List.generate(icons.length, (index) {
//           bool isSelected = selectedIndex == index;
//
//           return GestureDetector(
//               onTap: () {
//                 setState(() {
//                   selectedIndex = index;
//                 });
//               },
//               child: AnimatedContainer(
//                   duration: const Duration(milliseconds: 300),
//                   curve: Curves.easeInOut,
//                   padding:
//                   const EdgeInsets.symmetric(
//                       horizontal: 14, vertical: 8),
//                   decoration: BoxDecoration(
//                     color: isSelected
//                         ? Colors.blue.withOpacity(.1)
//                         : Colors.transparent,
//                     borderRadius: BorderRadius.circular(20),
//                   ),
//                   child: Row(
//                       children: [
//                         AnimatedScale(
//                           duration: const Duration(milliseconds: 300),
//                           scale: isSelected ? 1.2 : 1,
//                           child: Icon(
//                             icons[index],
//                             color:
//                             isSelected ? Colors.blue : Colors.grey
//                                 .shade600,
//                           ),
//                         ),
//                         if (isSelected)
//                           Padding(
//                             padding: const EdgeInsets.only(left: 8),
//                             child: AnimatedOpacity(
//                               duration: const Duration(
//                                   milliseconds: 300),
//                               opacity: isSelected ? 1 : 0,
//                               child: Text(
//                                 labels[index],
//                                 style: const TextStyle(
//                                   fontWeight: FontWeight.bold,
//                                   color: Colors.blue,
//                                 ),
//                               ),
//                             ),
//                           )
//                       ])
//               )
//           );
//         })
//     )
// )