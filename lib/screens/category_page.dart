// import 'package:eckart_clone/homepage.dart';
// import 'package:flutter/material.dart';
//
// import 'api_service/categoriesApi.dart';
//
// class CategoryPage extends StatelessWidget {
//   final String categoryName;
//
//
//  CategoryPage({super.key, required this.categoryName});
//  List<CategoryModel> categories = [];
//  @override
//  void initState() {
//    super.initState();
//    loadCategories();
//  }
//  void loadCategories() async{
//    categories = await CategoriesApi.fetchCategories();
//    setState(() {});
//  }
//
//   final Map<String ,List<String>> subCategories = {
//     'All Categories' : [
//       "Men's Fashions",
//       "Female's Fashions",
//       "Kid's Fashions"
//     ],
//     "Men's Fashions" : [
//       "Shirt",
//       "T-Shirt",
//       "Jeans",
//       "Formal",
//       "Lower",
//       "Under Garments",
//     ],
//     "Women's Fashions" : [
//       "Trouser",
//       "Shirt",
//       "T-Shirt",
//       "Jeans",
//       "Top",
//       "Lower",
//       "Under Garments",
//       "Suit",
//       "Kurti"
//     ],
//     "Kids" : [
//       "Shirt",
//       "T-Shirt",
//       "Jeans",
//       "Formal",
//       "Lower",
//       "Under Garments",
//     ]
//
//   };
//
//
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: Text(categoryName)),
//       body: Padding(
//           padding: const EdgeInsets.all(12),
//           // child:GridView.builder(
//           //     itemCount: subCategories[categoryName]?.length ?? 0,
//           //   gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
//           //       crossAxisSpacing: 12,
//           //       mainAxisSpacing: 12,
//           //       childAspectRatio: 1.1,
//           //       crossAxisCount: 2
//           //   ),
//           //   itemBuilder: (context, index){
//           //    final subCategory = subCategories[categoryName]![index];
//           //
//           //    return Container(
//           //      decoration:BoxDecoration(
//           //        color: Colors.grey.shade200,
//           //        borderRadius: BorderRadius.circular(12)
//           //      ),
//           //      child: Center(
//           //        child: Text(subCategory,style: TextStyle(fontWeight: FontWeight.bold),
//           //        ),
//           //      )
//           //    );
//           //   }
//           // )
//           child: GridView.builder(
//             itemCount: subCategories[categoryName]?.length ?? 0,
//             gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
//               crossAxisSpacing: 12,
//               mainAxisSpacing: 12,
//               childAspectRatio: 1.1,
//               crossAxisCount: 2,
//             ),
//             itemBuilder: (context, index) {
//               // final subCategory = subCategories[categoryName] ?? [];
//               final subCategory = items[index];
//               return Container(
//                 decoration: BoxDecoration(
//                   color: Colors.grey.shade200,
//                   borderRadius: BorderRadius.circular(12),
//                 ),
//                 child: Center(
//                   child: Text(
//                     subCategory,
//                     style: const TextStyle(fontWeight: FontWeight.bold),
//                   ),
//                 ),
//               );
//             },
//           )
//       ),
//     );
//   }
// }
import 'package:flutter/material.dart';

class CategoryPage extends StatefulWidget {
  const CategoryPage({super.key, required String categoryName});

  @override
  State<CategoryPage> createState() => _CategoryPageState();
}

class _CategoryPageState extends State<CategoryPage> {

  List items = [];

  @override
  void initState() {
    super.initState();
    loadCategories();
  }

  void loadCategories() {

    items = [
      "Kids",
      "Mans",
      "Womans"
    ];

    setState(() {});
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(
        title: const Text("Categories"),
      ),

      body: ListView.builder(
        itemCount: items.length,
        itemBuilder: (context, index) {

          final subCategory = items[index];

          return ListTile(
            title: Text(subCategory),
          );

        },
      ),
    );
  }
}