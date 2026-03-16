import 'package:flutter/material.dart';
import '../api_service/categoriesApi.dart';
import '../api_service/logout_api.dart';
import '../screens/login_page.dart';

// class Categorypage extends StatefulWidget {
//   @override
//   State<Categorypage> createState() => _CategorypageState();
// }
//
// class _CategorypageState extends State<Categorypage> {
//
//   final List<CategoryModel> categories = [
//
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
//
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
//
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
//
//   ];
//
//   @override
//   Widget build(BuildContext context) {
//
//     return Scaffold(
//       backgroundColor: const Color(0xffE5f3f3),
//
//       appBar: AppBar(
//         title: const Text(
//           "STORE ADMIN",
//           style: TextStyle(
//               fontSize: 20,
//               fontWeight: FontWeight.bold),
//         ),
//         backgroundColor: Colors.transparent,
//         elevation: 0,
//       ),
//
//       body: Padding(
//         padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
//
//         child: ListView.builder(
//
//           itemCount: categories.length,
//
//           itemBuilder: (context, index) {
//
//             final category = categories[index];
//
//             return Card(
//
//               child: ListTile(
//
//                 leading: const Icon(Icons.category),
//
//                 title: Text(
//                   category.name,
//                   style: const TextStyle(
//                       fontWeight: FontWeight.bold),
//                 ),
//
//                 trailing: const Icon(Icons.arrow_forward_ios),
//
//                 onTap: () {
//
//                   Navigator.push(
//                     context,
//
//                     MaterialPageRoute(
//
//                       builder: (_) => SubCategoryPage(
//
//                         categoryName: category.name,
//                         subCategories: category.subCategories,
//
//                       ),
//
//                     ),
//
//                   );
//
//                 },
//
//               ),
//
//             );
//
//           },
//
//         ),
//
//       ),
//
//     );
//
//   }
// }


class Categorypage extends StatefulWidget {
  const Categorypage({super.key});

  @override
  State<Categorypage> createState() => _CategorypageState();
}

class _CategorypageState extends State<Categorypage> {

  late Future categoryFuture;

  @override
  void initState() {
    super.initState();
    categoryFuture = CategoryService.fetchCategories();
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(title: const Text("Categories"),
        actions: [
          IconButton(onPressed: () async{
            bool isLoggedOut = await LogoutApi.logoutUser();
            if (isLoggedOut){
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(
                  builder: (context) => LoginPage(),

                ),
              );

            }

          }, icon: Icon(Icons.logout))
        ],
      ),

      body:
      // FutureBuilder(
      //   future: categoryFuture,
      //
      //   builder: (context, snapshot) {
      //
      //     if (snapshot.connectionState == ConnectionState.waiting) {
      //       return const Center(child: CircularProgressIndicator());
      //     }
      //
      //     if (snapshot.hasError) {
      //       return Center(child: Text(snapshot.error.toString()));
      //     }
      //
      //     final categories = snapshot.data as List;
      //
      //     return ListView.builder(
      //       itemCount: categories.length,
      //
      //       itemBuilder: (context, index) {
      //
      //         final category = categories[index];
      //
      //         return ListTile(
      //           title: Text(category["category_name"].toString()),
      //         );
      //       },
      //     );
      //   },
      // ),
      FutureBuilder<List<dynamic>>(
        future: CategoryService.fetchCategories(),
        builder: (context, snapshot) {

          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (snapshot.hasError) {
            return Center(child: Text(snapshot.error.toString()));
          }

          final categories = snapshot.data!;

          return ListView.builder(
            itemCount: categories.length,
            itemBuilder: (context, index) {

              final item = categories[index];

              return ListTile(
                leading: Image.network(
                  item["image"],
                  width: 40,
                  height: 40,
                ),
                title: Text(item["name"]),
              );
            },
          );
        },
      )
    );
  }
}
// class Categorypage extends StatefulWidget {
//   const Categorypage({super.key});
//
//   @override
//   State<Categorypage> createState() => _CategoryPageState();
// }
//
// class _CategoryPageState extends State<Categorypage> {
//
//   late Future categories;
//
//   @override
//   void initState() {
//     super.initState();
//     categories = CategoryService.getCategories();
//   }
//
//   @override
//   Widget build(BuildContext context) {
//
//     return Scaffold(
//
//       appBar: AppBar(title: Text("Categories")),
//
//       body: FutureBuilder(
//         future: categories,
//         builder: (context, snapshot) {
//
//           if (snapshot.connectionState == ConnectionState.waiting) {
//             return Center(child: CircularProgressIndicator());
//           }
//
//           if (snapshot.hasError) {
//             return Center(child: Text("Error"));
//           }
//
//           final data = snapshot.data as List;
//
//           return ListView.builder(
//             itemCount: data.length,
//             itemBuilder: (context, index) {
//
//               final category = data[index];
//
//               return ListTile(
//                 title: Text(category.name),
//               );
//             },
//           );
//         },
//       ),
//     );
//   }
// }
class CategoryModel {
  final int id;
  final String name;
  final String image;

  CategoryModel({
    required this.id,
    required this.name,
    required this.image,
  });

  factory CategoryModel.fromJson(Map<String, dynamic> json) {
    return CategoryModel(
      id: json['id'],
      name: json['category_name'],
      image: json['image'] ?? "",
    );
  }
}
// class CategoryModel {
//
//   final String name;
//   final List<String> subCategories;
//
//   CategoryModel({
//     required this.name,
//     required this.subCategories,
//   });

// }
// class CategoryModel {
//
//   String name;
//   String image;
//   bool isActive;
//   int subCount;
//
//   CategoryModel({
//     required this.name,
//     required this.image,
//     required this.isActive,
//     this.subCount = 0
//   });
//
// }
