import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:image_picker/image_picker.dart';
class Productpage extends StatefulWidget {
  @override
  State<Productpage> createState() => _ProductpageState();
}

class _ProductpageState extends State<Productpage> {
  String? selectedCategory;
  List<String> categories = [
    "Men",
    "Women",
    "Kids",
  ];

  String? selectedSubCategory;
  List<String> subCategories = [];
  Map<String, List<String>> subCategoryMap = {
    "Men": [
      "T-Shirt",
      "Shirt",
      "Jeans",
      "Lower",
      "Jacket"
    ],

    "Women": [
      "Top",
      "Kurti",
      "Dress",
      "Leggings",
      "Saree"
    ],

    "Kids": [
      "Kids T-Shirt",
      "Kids Jeans",
      "Kids Shorts",
      "Kids Dress"
    ]
  };

  final ImagePicker picker = ImagePicker();
  File? mainImage;
  List<File?> productImages = List.generate(5, (index)=>null);

  Future<void> pickMainImage() async {
    final XFile? image =
    await picker.pickImage(source: ImageSource.gallery);

    if (image != null) {
      setState(() {
        mainImage = File(image.path);
      });
    }
  }

  Future<void> pickExtraImage(int index) async {
    final XFile? image =
    await picker.pickImage(source: ImageSource.gallery);

    if (image != null) {
      setState(() {
        productImages[index] = File(image.path);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xffE5f3f3),
      appBar: AppBar(title: Text("Product Page"),backgroundColor: Colors.transparent,elevation: 0,),
      body:SafeArea(child:
      Form(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 10),
          child: SingleChildScrollView(
            child: Column(
              // mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
            
                Text("  Product Title",style: TextStyle(color: Colors.black,fontWeight: FontWeight.bold,fontSize: 16),),
                SizedBox(height: 5),
                TextField(
                  decoration: InputDecoration(
                    hintText: "Enter Product Title",
                    visualDensity: VisualDensity(horizontal: 0,vertical: -2),
                    isDense: true,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                      borderSide: BorderSide(color: Colors.black),
                    ),


                  ),
            
            
                ),
                SizedBox(height:10),
                Text("  SKU",style: TextStyle(color: Colors.black,fontWeight: FontWeight.bold,fontSize: 16),),
                SizedBox(height: 5),
                TextField(
                  decoration: InputDecoration(
                    hintText: "Enter Sku",
                    visualDensity: VisualDensity(horizontal: 0,vertical: -2),
                    isDense: true,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                      borderSide: BorderSide(color: Colors.black),
                    ),

                  ),
            
            
                ),
                SizedBox(height:10),

                Text("  Category",style: TextStyle(color: Colors.black,fontWeight: FontWeight.bold,fontSize: 16),),
                SizedBox(height: 5),
                DropdownButtonFormField<String>(
                  decoration: InputDecoration(
                    hintText: "Select Category",
                    visualDensity: VisualDensity(horizontal: 0,vertical: -2),
                    isDense: true,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                      borderSide: BorderSide(color: Colors.black),
                    ),
                  ),
                  value: selectedCategory,
                  items: categories.map((category) {
                    return DropdownMenuItem(
                      value: category,
                      child: Text(category),
                    );
                  }).toList(),

                  onChanged: (value) {
                    setState(() {
                      selectedCategory = value;
                      subCategories = subCategoryMap[value] ?? [];
                      selectedSubCategory = null;
                    });
          },
                  ),
                SizedBox(height:10),
                Text("  Sub Category",style: TextStyle(color: Colors.black,fontWeight: FontWeight.bold,fontSize: 16),),
                SizedBox(height: 5),
                DropdownButtonFormField<String>(
                  decoration: InputDecoration(
                    hintText: "Select Sub Category",
                    visualDensity: VisualDensity(horizontal: 0,vertical: -2),
                    isDense: true,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                      borderSide: BorderSide(color: Colors.black),
                    ),

                  ),
                  value: selectedSubCategory,
                  items: subCategories.map((sub) {
                    return DropdownMenuItem(
                      value: sub,
                      child: Text(sub),
                    );
                  }).toList(),

                  onChanged: (value) {
                    setState(() {
                      selectedSubCategory = value;
                    });
                  },

                ),
                SizedBox(height:10),
                Text("  Main Image",style: TextStyle(color: Colors.black,fontWeight: FontWeight.bold,fontSize: 16),),
                SizedBox(height: 5),
                GestureDetector(
                  onTap: pickMainImage,
                  child: Container(
                    height: 180,
                    width: double.infinity,
                    decoration: BoxDecoration(
                      color: Colors.grey.shade200,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: Colors.grey.shade400),
                    ),
                    child: mainImage == null
                        ? Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.add_a_photo, size: 40),
                        SizedBox(height: 5),
                        Text("Upload Main Image"),
                      ],
                    )
                        : ClipRRect(
                      borderRadius: BorderRadius.circular(12),
                      child: Image.file(
                        mainImage!,
                        fit: BoxFit.cover,
                        width: double.infinity,
                      ),
                    ),

                )
                ),
                SizedBox(height:10),
                Text("  Product Images",style: TextStyle(color: Colors.black,fontWeight: FontWeight.bold,fontSize: 16),),
                SizedBox(height: 5),
                // GridView.builder(
                //     shrinkWrap: true,
                //     physics: NeverScrollableScrollPhysics(),
                //     gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                //         crossAxisCount: 3,
                //         mainAxisSpacing: 10,
                //         crossAxisSpacing: 10
                //     ),
                //     itemBuilder: (context, index) {
                //   return GestureDetector(
                //     onTap: () => pickExtraImage(index),
                //     child: AnimatedContainer(
                //       duration: const Duration(milliseconds: 300),
                //       padding: const EdgeInsets.all(5),
                //       decoration: BoxDecoration(
                //         color: Colors.grey.shade200,
                //         borderRadius: BorderRadius.circular(10),
                //         border: Border.all(color: Colors.grey.shade400),
                //       ),
                //       child: productImages[index] == null
                //           ? Icon(Icons.add, size: 40)
                //           : ClipRRect(
                //         borderRadius: BorderRadius.circular(10),
                //         child: Image.file(
                //           productImages[index]!,
                //           fit: BoxFit.cover,
                //
                //     ),
                //       ),
                //     )
                //   );
                // })
                GridView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: productImages.length,
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 3,
                    mainAxisSpacing: 10,
                    crossAxisSpacing: 10,
                  ),
                  itemBuilder: (context, index) {
                    return GestureDetector(
                      onTap: () => pickExtraImage(index),
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 300),
                        padding: const EdgeInsets.all(5),
                        decoration: BoxDecoration(
                          color: Colors.grey.shade200,
                          borderRadius: BorderRadius.circular(10),
                          border: Border.all(color: Colors.grey.shade400),
                        ),
                        child: productImages[index] == null
                            ? const Icon(Icons.add, size: 40)
                            : ClipRRect(
                          borderRadius: BorderRadius.circular(10),
                          child: Image.file(
                            productImages[index]!,
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),
                    );
                  },
                ),
                SizedBox(height:10),
                Text("Product Description",style: TextStyle(color: Colors.black,fontWeight: FontWeight.bold,fontSize: 16),),
                SizedBox(height: 5),
                TextField(
                  maxLines: 5,
                  decoration: InputDecoration(
                    hintText: "Enter Product Description",
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                      borderSide: BorderSide(color: Colors.black),
                    ),

                  ),

                ),
                SizedBox(height:10),
                Text("Product Price",style: TextStyle(color: Colors.black,fontWeight: FontWeight.bold,fontSize: 16),),
                SizedBox(height: 5),
                TextFormField(
                  inputFormatters: [
                    FilteringTextInputFormatter.digitsOnly
                  ],
                  keyboardType: TextInputType.number,

                  decoration: InputDecoration(
                    isDense: true,
                    visualDensity: VisualDensity(horizontal: 0,vertical: -2),

                    prefixText: "₹ ",
                    prefixStyle: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Colors.black,
                    ),
                    hintText: "Enter Product Price",
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                      borderSide: BorderSide(color: Colors.black),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                      borderSide: BorderSide(color: Colors.black),
                    ),

                  ),

                ),
                SizedBox(height:10),
                Row(
                  children: [
                    Expanded(child: ElevatedButton(onPressed: (){},
                      style:ElevatedButton.styleFrom(shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10)
                      ),backgroundColor: Colors.black,
                        foregroundColor: Colors.white
                      ),
                      child: Text("Upload Products"),
                    )
                    ),

                  ],
                ),
            SizedBox(height:20)
            
              ]
            ),
          ),
        ),
      ),
      )
    );
  }
}