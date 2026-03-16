// import 'package:flutter/material.dart';
//
// class SubCategoryPage extends StatelessWidget {
//
//   final String categoryName;
//   final List<String> subCategories;
//
//   const SubCategoryPage({
//     super.key,
//     required this.categoryName,
//     required this.subCategories,
//   });
//
//   @override
//   Widget build(BuildContext context) {
//
//     return Scaffold(
//       appBar: AppBar(
//         title: Text(categoryName),
//       ),
//
//       body: SafeArea(
//         child:
//         Padding(padding: const EdgeInsets.all(16),
//         child: Column(
//           children: [
//
//             Expanded(
//               child: GridView.builder(
//
//                 gridDelegate:
//                 const SliverGridDelegateWithFixedCrossAxisCount(
//                   crossAxisCount: 2,
//                   mainAxisSpacing: 15,
//                   crossAxisSpacing: 15,
//                   childAspectRatio: 3,
//                 ),
//                 itemCount: subCategories.length,
//                 itemBuilder: (context, index) {
//
//                   final sub = subCategories[index];
//
//                   return Container(
//                     alignment: Alignment.center,
//                     decoration: BoxDecoration(
//                       color: Colors.blue.shade50,
//                       borderRadius: BorderRadius.circular(12),
//                     ),
//                     child: Text(
//                       sub,
//                       style: const TextStyle(
//                         fontWeight: FontWeight.bold,
//                         fontSize: 16,
//                       ),
//                     ),
//                   );
//
//                 },
//               ),
//             ),
//           ],
//         ),
//       ),
//       ),
//     );
//   }
// }
import 'package:flutter/material.dart';

class SubCategoryPage extends StatefulWidget {
  final String categoryName;
  final List<String> subCategories;

  const SubCategoryPage({
    super.key,
    required this.categoryName,
    required this.subCategories,
  });

  @override
  State<SubCategoryPage> createState() => _SubCategoryPageState();
}

class _SubCategoryPageState extends State<SubCategoryPage> {

  late List<String> subCategories;

  @override
  void initState() {
    super.initState();
    subCategories = List.from(widget.subCategories);
  }

  // ADD SUBCATEGORY
  void addSubCategory() {
    TextEditingController controller = TextEditingController();

    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text("Add Subcategory"),
          content: TextField(
            controller: controller,
            decoration: const InputDecoration(
              hintText: "Enter subcategory name",
            ),
          ),
          actions: [

            TextButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: const Text("Cancel"),
            ),

            ElevatedButton(
              onPressed: () {

                if (controller.text.isNotEmpty) {
                  setState(() {
                    subCategories.add(controller.text);
                  });
                }

                Navigator.pop(context);
              },
              child: const Text("Add"),
            )
          ],
        );
      },
    );
  }

  // EDIT SUBCATEGORY
  void editSubCategory(int index) {

    TextEditingController controller =
    TextEditingController(text: subCategories[index]);

    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text("Edit Subcategory"),
          content: TextField(
            controller: controller,
          ),
          actions: [

            TextButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: const Text("Cancel"),
            ),

            ElevatedButton(
              onPressed: () {

                setState(() {
                  subCategories[index] = controller.text;
                });

                Navigator.pop(context);
              },
              child: const Text("Update"),
            )
          ],
        );
      },
    );
  }

  // DELETE SUBCATEGORY
  void deleteSubCategory(int index) {
    setState(() {
      subCategories.removeAt(index);
    });
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(
        title: Text(widget.categoryName),
      ),

      floatingActionButton: FloatingActionButton(
        onPressed: addSubCategory,
        child: const Icon(Icons.add),
      ),

      body: GridView.builder(

        padding: const EdgeInsets.all(16),

        gridDelegate:
        const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          mainAxisSpacing: 15,
          crossAxisSpacing: 15,
          childAspectRatio: 3,
        ),

        itemCount: subCategories.length,

        itemBuilder: (context, index) {

          final sub = subCategories[index];

          return GestureDetector(

            onLongPress: () {

              showModalBottomSheet(
                context: context,
                builder: (context) {

                  return Wrap(
                    children: [

                      ListTile(
                        leading: const Icon(Icons.edit),
                        title: const Text("Edit"),
                        onTap: () {
                          Navigator.pop(context);
                          editSubCategory(index);
                        },
                      ),

                      ListTile(
                        leading: const Icon(Icons.delete),
                        title: const Text("Delete"),
                        onTap: () {
                          Navigator.pop(context);
                          deleteSubCategory(index);
                        },
                      ),

                    ],
                  );

                },
              );

            },

            child: Container(

              alignment: Alignment.center,

              decoration: BoxDecoration(
                color: Colors.blue.shade50,
                borderRadius: BorderRadius.circular(12),
              ),

              child: Text(
                sub,
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                ),
              ),

            ),
          );
        },
      ),
    );
  }
}