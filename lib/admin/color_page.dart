// import 'package:flutter/material.dart';
// class SubCategorypage extends StatefulWidget {
//   @override
//   State<SubCategorypage> createState() => _SubCategorypageState();
// }
//
// class _SubCategorypageState extends State<SubCategorypage> {
//   String? selectedCategory;
//   List<TextEditingController> controllers = [];
//   Map<String, List<String>> subcategories = {
//
//     "Men": [
//       "Shirt",
//       "Jeans",
//       "Formal",
//       "Lower",
//       "Under Garments"
//     ],
//
//     "Women": [
//       "Jeans",
//       "Top",
//       "Lower",
//       "T Shirt - Lower",
//       "Kurti",
//       "Trowser",
//       "Under Garments",
//       "Suit"
//     ],
//
//     "Kids": [
//       "Jeans",
//       "Shirt",
//       "Lower",
//       "T Shirt",
//       "Under Garments",
//       "Suit"
//     ]
//   };
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Color(0xffE5f3f3),
//       body: Padding(
//         padding: const EdgeInsets.symmetric(horizontal: 12),
//         child: Column(
//         children: [
//           const SizedBox(height: 20),
//
//           const Align(
//             alignment: Alignment.centerLeft,
//             child: Text(
//               "Sub Category",
//               style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
//             ),
//           ),
//
//           const SizedBox(height: 20),
//           Row(
//             children: [
//               SizedBox(
//                 width: MediaQuery.of(context).size.width * 0.6,
//                 child: TextField(
//                   decoration: InputDecoration(
//                     hintText: "Search Subcategory...",
//                     hintStyle: const TextStyle(fontSize: 14),
//                     filled: true,
//                     fillColor: Colors.white,
//                     visualDensity: VisualDensity(horizontal: 0, vertical: -3),
//                     isDense: true,
//                     prefixIcon: const Icon(Icons.search),
//                     border: OutlineInputBorder(
//                       borderRadius: BorderRadius.circular(10),
//                       borderSide: BorderSide.none,
//                     ),
//                   ),
//                 ),
//               ),
//               const SizedBox(width: 10),
//               ElevatedButton(
//                 onPressed: () {
//                     controllers = [TextEditingController()];
//
//                     showDialog(
//                       context: context,
//                       builder: (context) {
//
//                         return StatefulBuilder(
//                           builder: (context, setStateDialog) {
//
//                             return AlertDialog(
//
//                               title: Text("Add Subcategories"),
//
//                               content: SingleChildScrollView(
//                                 child: Column(
//                                   children: [
//
//
//                                     DropdownButtonFormField<String>(
//
//                                       hint: Text("Select Category"),
//
//                                       value: selectedCategory,
//
//                                       items: subcategories.keys.map((cat) {
//
//                                         return DropdownMenuItem(
//                                           value: cat,
//                                           child: Text(cat),
//                                         );
//
//                                       }).toList(),
//
//                                       onChanged: (value) {
//                                         setStateDialog(() {
//                                           selectedCategory = value;
//                                         });
//                                       },
//
//                                     ),
//
//                                     SizedBox(height: 15),
//
//                                     /// Dynamic Fields
//                                     Column(
//                                       children: List.generate(
//                                         controllers.length,
//                                             (index) {
//
//                                           return Row(
//                                             children: [
//
//                                               Expanded(
//                                                 child: TextField(
//                                                   controller: controllers[index],
//                                                   decoration: InputDecoration(
//                                                     hintText: "Subcategory name",
//                                                   ),
//                                                 ),
//                                               ),
//
//                                               IconButton(
//                                                 icon: Icon(Icons.remove_circle,
//                                                     color: Colors.red),
//
//                                                 onPressed: () {
//
//                                                   setStateDialog(() {
//                                                     controllers.removeAt(index);
//                                                   });
//
//                                                 },
//                                               )
//
//                                             ],
//                                           );
//
//                                         },
//                                       ),
//                                     ),
//
//                                     SizedBox(height: 10),
//
//                                     /// Add Field Button
//                                     Align(
//                                       alignment: Alignment.centerLeft,
//
//                                       child: TextButton(
//                                         onPressed: () {
//
//                                           setStateDialog(() {
//                                             controllers.add(TextEditingController());
//                                           });
//
//                                         },
//
//                                         child: Text("+ Add Field"),
//                                       ),
//                                     )
//
//                                   ],
//                                 ),
//                               ),
//
//                               actions: [
//
//                                 ElevatedButton(
//
//                                   onPressed: () {
//
//                                     if (selectedCategory == null) return;
//
//                                     setState(() {
//
//                                       for (var c in controllers) {
//
//                                         if (c.text.isNotEmpty) {
//
//                                           subcategories[selectedCategory]!.add(c.text);
//
//                                         }
//
//                                       }
//
//                                     });
//
//                                     Navigator.pop(context);
//
//                                   },
//
//                                   child: Text("Save"),
//                                 )
//
//                               ],
//                             );
//                           },
//                         );
//                       },
//                     );
//                   },
//                 style: ElevatedButton.styleFrom(
//                     backgroundColor: Color(0xff1f5e6d),
//                     foregroundColor: Colors.white,
//                     shape:RoundedRectangleBorder(
//                       borderRadius: BorderRadiusGeometry.circular(10),
//                     ),
//                     visualDensity: VisualDensity(horizontal: 0,vertical: -1)
//                 ),
//                 child: Text("+  Add New"),
//               ),
//             ],
//           ),
//          SizedBox(height:20),
//           Expanded(
//             child: ListView(
//
//               children: subcategories.entries.map((entry) {
//
//                 return Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//
//                   children: [
//
//                     /// Category Title
//                     Padding(
//                       padding: const EdgeInsets.symmetric(vertical: 8),
//                       child: Text(
//                         entry.key,
//                         style: TextStyle(
//                             fontSize: 18,
//                             fontWeight: FontWeight.bold,
//                             color: Color(0xff1f5e6d)),
//                       ),
//                     ),
//
//                     /// Subcategory Grid
//                     Wrap(
//                       spacing: 10,
//                       runSpacing: 10,
//
//                       children: entry.value.map((sub) {
//
//                         return Container(
//
//                           padding: EdgeInsets.symmetric(
//                               horizontal: 15,
//                               vertical: 8),
//
//                           decoration: BoxDecoration(
//                             color: Colors.white,
//                             borderRadius: BorderRadius.circular(10),
//                             boxShadow: [
//                               BoxShadow(
//                                 blurRadius: 3,
//                                 color: Colors.black12,
//                               )
//                             ],
//                           ),
//
//                           child: Text(
//                             sub,
//                             style: TextStyle(fontSize: 14),
//                           ),
//
//                         );
//
//                       }).toList(),
//                     ),
//
//                     SizedBox(height: 20)
//
//                   ],
//                 );
//
//               }).toList(),
//
//             ),
//           ),
//         ],
//       ),
//       ),
//     );
//   }
// }


import 'package:flutter/material.dart';
// import 'package:flutter_colorpicker/flutter_colorpicker.dart';
import 'package:flex_color_picker/flex_color_picker.dart';


class ColorModel {
  String name;
  Color color;

  ColorModel({
    required this.name,
    required this.color,
  });
}



class ColorPage extends StatefulWidget {
  const ColorPage({super.key});

  @override
  State<ColorPage> createState() => _ColorPageState();
}

class _ColorPageState extends State<ColorPage> {
  Color selectedColor = Colors.blue;
  TextEditingController colorController = TextEditingController();

  List<Map<String, dynamic>> colorList = [];
  void openColorPicker() async {
    Color tempColor = selectedColor;
    final picked = await showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text("Select Color",style: TextStyle(color:Colors.black),),
          content: SingleChildScrollView(
            child: ColorPicker(
              color: tempColor,
              onColorChanged: (Color color) {
                tempColor = color;
              },
              pickersEnabled: const {
                ColorPickerType.primary: true,
                ColorPickerType.accent: true,
                ColorPickerType.wheel: true,
              },
            ),
          ),
          backgroundColor: Color(0xffE5F3F3),
          actions: [
            TextButton(
              child: const Text("Cancel"),
              style: TextButton.styleFrom(
                foregroundColor: Colors.black,
              ),
              onPressed: () => Navigator.pop(context),
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.black,
              foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10))
        ),
              child: const Text("Select"),
              onPressed: () => Navigator.pop(context, tempColor),
            ),
          ],
        );
      },
    );

    if (picked != null) {
      setState(() {
        selectedColor = picked;
      });
    }
  }
  void addColor() {
    setState(() {
      colorList.add({
        "color": selectedColor,
      });
    });
  }
  // void addColor() {
  //
  //   if (colorController.text.trim().isEmpty) {
  //
  //     ScaffoldMessenger.of(context).showSnackBar(
  //       const SnackBar(
  //         content: Text("Enter color name"),
  //       ),
  //     );
  //
  //     return;
  //   }
  //
  //   setState(() {
  //
  //     colorList.add({
  //       // "name": colorController.text,
  //       "color": selectedColor,
  //     });
  //
  //     colorController.clear();
  //   });
  // }
  // void addColor() {
  //   if (colorController.text.isEmpty) return;
  //
  //   setState(() {
  //     colorList.add({
  //       "name": colorController.text,
  //       "color": selectedColor,
  //     });
  //
  //     colorController.clear();
  //   });
  // }
  // void openColorPicker() {
  //   showDialog(
  //     context: context,
  //     builder: (context) {
  //       Color tempColor = selectedColor;
  //
  //       return AlertDialog(
  //         title: const Text("Pick Color"),
  //         content: SingleChildScrollView(
  //           child: ColorPicker(
  //             pickerColor: selectedColor,
  //             onColorChanged: (color) {
  //               tempColor = color;
  //             },
  //           ),
  //         ),
  //         backgroundColor: Color(0xffE5F3F3),
  //         actions: [
  //           TextButton(
  //             style: TextButton.styleFrom(
  //               foregroundColor: Colors.black,
  //             ),
  //             child: const Text("Cancel"),
  //             onPressed: () => Navigator.pop(context),
  //           ),
  //           ElevatedButton(
  //             style: ElevatedButton.styleFrom(
  //               backgroundColor: Colors.black,
  //               shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
  //               foregroundColor: Colors.white,
  //             ),
  //             child: const Text("Select"),
  //             onPressed: () {
  //               setState(() {
  //                 selectedColor = tempColor;
  //               });
  //               Navigator.pop(context);
  //             },
  //           )
  //         ],
  //       );
  //     },
  //   );
  // }
  //
  // final TextEditingController colorController = TextEditingController();
  //
  // Color selectedColor = Colors.grey;
  //
  // List<Map<String, dynamic>> colorList = [];
  //
  // void addColor() {
  //   if (colorController.text.isEmpty) return;
  //
  //   setState(() {
  //     colorList.add({
  //       "color": selectedColor
  //     });
  //
  //     colorController.clear();
  //   });
  // }
  //
  // void deleteColor(int index) {
  //   setState(() {
  //     colorList.removeAt(index);
  //   });
  // }
  //
  // void editColor(int index) {
  //   colorController.text = colorList[index]["name"];
  //
  //   setState(() {
  //     selectedColor = colorList[index]["color"];
  //     colorList.removeAt(index);
  //   });
  // }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      backgroundColor: const Color(0xffE5F3F3),

      appBar: AppBar(
        title: const Text("Manage Colors"),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),

      body: Padding(
        padding: const EdgeInsets.all(12),

        child: Column(
          children: [

            /// ADD COLOR CARD
            Container(
              padding: const EdgeInsets.all(15),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
              ),

              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    "Add New Color",
                    style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold),
                  ),

                  const SizedBox(height: 15),
                  Row(
                    children: [
                      /// COLOR PICKER
                      GestureDetector(
                        onTap: openColorPicker,
                        child: Container(
                          height: 45,
                          width: 75,
                          decoration: BoxDecoration(
                            color: selectedColor,
                            borderRadius: BorderRadius.circular(8),
                            border: Border.all(color: Colors.grey),
                          ),
                        ),
                      ),

                      const SizedBox(width: 10),

                      /// ADD BUTTON
                      Expanded(
                        child: ElevatedButton(
                          onPressed: addColor,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.black,
                            foregroundColor: Colors.white,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10),
                            ),
                          ),
                          child: const Text("Add"),
                        ),
                      )
                    ],
                  )
                ],
              ),
            ),

            const SizedBox(height: 20),

            /// COLOR LIST
            Expanded(
              child: Container(
                padding: const EdgeInsets.all(15),

                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                ),

                child:
                // ListView.builder(
                //   itemCount: colorList.length,
                //   itemBuilder: (context, index) {
                //
                //     final color = colorList[index];
                //
                //     return Container(
                //       margin: const EdgeInsets.only(bottom: 10),
                //       padding: const EdgeInsets.all(12),
                //
                //       decoration: BoxDecoration(
                //         borderRadius: BorderRadius.circular(10),
                //         color: const Color(0xffF5F5F5),
                //       ),
                //
                //       child: Row(
                //         children: [
                //
                //           /// COLOR NAME
                //           Expanded(
                //             child: Text(
                //               color["name"],
                //               style: const TextStyle(
                //                   fontSize: 16,
                //                   fontWeight: FontWeight.w500),
                //             ),
                //           ),
                //
                //           /// COLOR BOX
                //           Container(
                //             height: 25,
                //             width: 25,
                //             decoration: BoxDecoration(
                //               color: color["color"],
                //               borderRadius: BorderRadius.circular(4),
                //             ),
                //           ),
                //
                //           const SizedBox(width: 20),
                //
                //           /// EDIT
                //           IconButton(
                //             icon: const Icon(Icons.edit,
                //                 color: Colors.orange),
                //             onPressed: () => editColor(index),
                //           ),
                //
                //           /// DELETE
                //           IconButton(
                //             icon: const Icon(Icons.delete,
                //                 color: Colors.red),
                //             onPressed: () => deleteColor(index),
                //           ),
                //         ],
                //       ),
                //     );
                //   },
                // ),
                // ListView.builder(
                //   itemCount: colorList.length,
                //   itemBuilder: (context, index) {
                //     final item = colorList[index];
                //
                //     return ListTile(
                //       title: Text(item["name"]),
                //       leading: Container(
                //         width: 25,
                //         height: 25,
                //         decoration: BoxDecoration(
                //           color: item["color"],
                //           borderRadius: BorderRadius.circular(4),
                //         ),
                //       ),
                //       trailing: Row(
                //         mainAxisSize: MainAxisSize.min,
                //         children: [
                //           IconButton(
                //             icon: const Icon(Icons.edit, color: Colors.orange),
                //             onPressed: () {
                //               colorController.text = item["name"];
                //               selectedColor = item["color"];
                //               setState(() {
                //                 colorList.removeAt(index);
                //               });
                //             },
                //           ),
                //           IconButton(
                //             icon: const Icon(Icons.delete, color: Colors.red),
                //             onPressed: () {
                //               setState(() {
                //                 colorList.removeAt(index);
                //               });
                //             },
                //           ),
                //         ],
                //       ),
                //     );
                //   },
                // )
            //     return ListTile(
            //     leading: Container(
            //     width: 30,
            //     height: 30,
            //     decoration: BoxDecoration(
            //       color: item["color"],
            //       borderRadius: BorderRadius.circular(6),
            //     ),
            //   ),
            //   title: const Text("Color"),
            //   trailing: Row(
            //     mainAxisSize: MainAxisSize.min,
            //     children: [
            //       IconButton(
            //         icon: const Icon(Icons.delete, color: Colors.red),
            //         onPressed: () {
            //           setState(() {
            //             colorList.removeAt(index);
            //           });
            //         },
            //       ),
            //     ],
            //   ),
            // )
                ListView.builder(
                  itemCount: colorList.length,
                  itemBuilder: (context, index) {

                    final item = colorList[index];

                    return ListTile(
                      leading: Container(
                        width: 30,
                        height: 30,
                        decoration: BoxDecoration(
                          color: item["color"],
                          borderRadius: BorderRadius.circular(6),
                        ),
                      ),

                      title: const Text("Color"),

                      trailing: IconButton(
                        icon: const Icon(Icons.delete, color: Colors.red),
                        onPressed: () {
                          setState(() {
                            colorList.removeAt(index);
                          });
                        },
                      ),
                    );
                  },
                )
              ),
            )
          ],
        ),
      ),
    );
  }
}