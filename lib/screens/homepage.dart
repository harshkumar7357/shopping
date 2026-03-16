import 'package:carousel_slider/carousel_slider.dart';
import 'package:eckart_clone/gradient_designs/app_gradient.dart';
import 'package:eckart_clone/screens/bottom.dart';
import 'package:eckart_clone/utilities/bottomNav.dart';
import 'package:eckart_clone/utilities/slider.dart';
import 'package:eckart_clone/models/useFilters.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:provider/provider.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'dart:io';
import '../utilities/cart_controller.dart';
import 'cart_screen.dart';
import 'category_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {

  File? image;
  final ImagePicker picker = ImagePicker();
  Future pickImageFromCamera() async {
    final pickedFile = await picker.pickImage(source: ImageSource.camera);

    if (pickedFile != null) {
      setState(() {
        image = File(pickedFile.path);
      });
    }
  }
  List<Product> get filteredProducts {
    return filterController.applyFilters(products);
  }

  List<Category> categories = [
    Category(
      name: "All Categories",
      image: "https://images.unsplash.com/photo-1441986300917-64674bd600d8",
    ),


    Category(
      name: "Men",
      image: "https://images.unsplash.com/photo-1617114919297-3c8ddb01f599?w",
    ),

    Category(
      name: "Women",
      image: "https://images.unsplash.com/photo-1483985988355-763728e1935b",
    ),
    Category(
      name: "Kids",
      // image: "https://images.unsplash.com/photo-1518837695005-2083093ee35b",
      image: "https://plus.unsplash.com/premium_photo-1701984401514-a32a73eac549"
    ),

  ];

  List<Product> products = [
    Product(
      name: "Stylish Kurtis",
      image: [
        "https://images.unsplash.com/photo-1602810318383-e386cc2a3ccf",
        "https://images.unsplash.com/photo-1708534419572-6e6614a53ca1",
        "https://images.unsplash.com/photo-1745313452052-0e4e341f326c"

      ],
      price: 499,
      // rating: 4.5,
      discount: 449,
      category: 'Fashion',
      gender: 'Women',
      description:
          "A stylish floral printed kurti made from soft breathable fabric. Perfect for casual outings, office wear, and daily comfort.",
    ),
    Product(
      name: "Western Dress",
      image: [
        "https://images.unsplash.com/photo-1496747611176-843222e1e57c",
        "https://plus.unsplash.com/premium_photo-1676236306466-25ba882070b3",
        "https://images.unsplash.com/photo-1640923160720-35dddb6348ab"
      ],
      price: 799,
      // rating: 3.0,
      discount: 791,
      category: 'Fashion',
      gender: 'Women',
      description:
          "Trendy western dress designed with modern patterns and smooth fabric. Perfect choice for parties, dinners, and stylish outings.",
    ),
    Product(
      name: "Designer Saree",
      image: [
        "https://images.unsplash.com/photo-1610030469983-98e550d6193c",
        "https://images.unsplash.com/photo-1609748340041-f5d61e061ebc",
        "https://images.unsplash.com/photo-1610030468706-9a6dbad49b0a"
      ],
      price: 999,
      // rating: 5.0,
      discount: 899,
      category: 'Fashion',
      gender: 'Women',
      description:
          "Elegant designer saree crafted with premium quality fabric and detailed border work. Ideal for weddings, parties, and festive occasions.",
    ),
    Product(
      name: "Men Shirt",
      image: [
        // "https://images.unsplash.com/photo-1593030761757-71fae45fa0e7"
        "https://plus.unsplash.com/premium_photo-1683140435505-afb6f1738d11",
        "https://images.unsplash.com/photo-1607345366928-199ea26cfe3e",
        "https://images.unsplash.com/photo-1740711152088-88a009e877bb"
      ],
      price: 599,
      // rating: 5.0,
      discount: 559,
      category: 'Fashion',
      gender: 'Men',
      description:
          "Classic casual shirt made with lightweight cotton material. Provides a comfortable fit and a smart look for everyday wear.",
    ),
    Product(
      name: "Kids Frock",
      image: [
        // "https://images.unsplash.com/photo-1518837695005-2083093ee35b",
        "https://images.unsplash.com/photo-1653686933006-249b035f9ee0",
        "https://images.unsplash.com/photo-1759313560250-3bb4bc1d10bc",
        "https://images.unsplash.com/photo-1621163327889-581607524821"

      ],
      price: 399,
      // rating: 4.7,
      discount: 395,
      category: 'Fashion',
      gender: 'Kids',
      description:
          "Cute and colorful kids frock made with soft and comfortable fabric. Perfect for parties, birthdays, and everyday playful wear.",
    ),
    Product(
      name: "Sports Shoes",
      image: [
        "https://images.unsplash.com/photo-1542291026-7eec264c27ff",
        "https://images.unsplash.com/photo-1606107557195-0e29a4b5b4aa",
        "https://images.unsplash.com/photo-1595341888016-a392ef81b7de"
      ],
      price: 1299,
      // rating: 5.0,
      discount: 1199,
      category: 'Fashion',
      gender: 'Men',
      description:
          "Lightweight sports shoes designed for comfort and durability. Ideal for running, gym workouts, walking, and daily activities.",
    ),
    Product(
      name: "Handbag",
      image: [
        "https://images.unsplash.com/photo-1584917865442-de89df76afd3",
        "https://images.unsplash.com/photo-1682745230951-8a5aa9a474a0",
        "https://images.unsplash.com/photo-1683921590274-a83862cb11c3"
      ],
      price: 899,
      // rating: 5.0,
      discount: 795,
      category: 'Accessories',
      gender: 'Men',
      description:
          "Elegant handbag with spacious compartments and stylish design. Perfect for carrying essentials while adding a fashionable touch.",
    ),
    Product(
      name: "Smart Watch",
      image: [
        // "https://images.unsplash.com/photo-1511707171634-5f897ff02aa9",
        "https://images.unsplash.com/photo-1617043983671-adaadcaa2460",
        "https://images.unsplash.com/photo-1632794716789-42d9995fb5b6",
        "https://images.unsplash.com/photo-1696688713460-de12ac76ebc6"
      ],
      price: 1499,
      // rating: 5.0,
      discount: 1299,
      category: 'Accessories',
      gender: 'Men',
      description:
          "Smart watch with fitness tracking, notifications, and modern display. Helps you stay connected while monitoring your daily health activities.",
    ),
    Product(
      name: "Wireless Earbuds",
      image: [
        "https://images.unsplash.com/photo-1632247541401-3d4a8d516595?w",
        "https://images.unsplash.com/photo-1722439667098-f32094e3b1d4",
        "https://images.unsplash.com/photo-1606220945770-b5b6c2c55bf1"
      ],
      price: 1799,
      // rating: 5.0,
      discount: 1599,
      category: 'Accessories',
      gender: 'Men',
      description:
          "High-quality wireless earbuds with clear sound and deep bass. Perfect for music, calls, workouts, and daily entertainment.",
    ),
    Product(
      name: "Kitchen Set",
      image: [
        // "https://images.unsplash.com/photo-1586201375761-83865001e31c"
        "https://plus.unsplash.com/premium_photo-1714675739908-77cb49698469",
        "https://images.unsplash.com/photo-1686820740642-5a1fcd0300a9",
        "https://plus.unsplash.com/premium_photo-1678476447459-3ad4fd4759ee",
        "https://images.unsplash.com/photo-1591872203534-278fc084969e"
      ],
      price: 699,
      // rating: 5.0,
      discount: 599,
      category: 'Home Set',
      gender: 'Female',
      description:"Complete kitchen utensil set made with durable and safe materials. Designed to make cooking easier and more organized in your kitchen.",
    ),
  ];

  Future<void> _refreshPage() async {
    await Future.delayed(const Duration(seconds: 2));
    setState(() {
      filterController.clearFilters();
    });
  }

  Future<void> openFlipkartFilters() async {
    final result = await Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const FlipkartFilterScreen()),
    );

    if (result != null && result is FlipkartFilterResult) {
      // setState(() {
      //   selectedGender = result.genders.isNotEmpty ? result.genders.first : "";
      //   selectedCategory = result.categories.isNotEmpty
      //       ? result.categories.first
      //       : "";
      //
      //   selectedSort = "";
      //
      // Apply price + rating filtering in your getter
      // });
      //
    }
  }
  void openOptionSheet(String type) {
    List<String> options = [];

    if (type == "Sort") {
      options = [
        "Price Low to High",
        "Price High to Low",
      ];
    }

    if (type == "Gender") {
      options = [
        "Men",
        "Women",
        "Kids",
      ];
    }

    if (type == "Category") {
      options = [
        "Fashion",
        "Accessories",
        "Home Set",
      ];
    }

    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) {
        return ListView.builder(
          shrinkWrap: true,
          itemCount: options.length,
          itemBuilder: (context, index) {
            return ListTile(
              title: Text(options[index]),
              onTap: () {
                setState(() {
                  if (type == "Sort") {
                    filterController.selectedSort = options[index];
                  }

                  if (type == "Gender") {
                    filterController.selectedGender = options[index];
                  }

                  if (type == "Category") {
                    filterController.selectedCategory = options[index];
                  }
                });

                Navigator.pop(context);
              },
            );
          },
        );
      },
    );
  }
  Widget _buildFilterButton(String title) {
    return Container(
      // padding: EdgeInsets.symmetric(horizontal:MediaQuery.of(context).size.width * 0.001),
      // padding: EdgeInsetsGeometry.only(right: 2),
      margin: EdgeInsets.symmetric(horizontal: 2),

      child: OutlinedButton(
        style: OutlinedButton.styleFrom(
          foregroundColor: Colors.black,
          backgroundColor: Colors.white,
          side: BorderSide(color: Colors.black),
          padding: EdgeInsets.symmetric(
            // horizontal: MediaQuery.of(context).size.width * 0.029,
            vertical: 6,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          ),
        ),
        onPressed: () {
          if (title == "Filters") {
            openFlipkartFilters();
          } else if (title == "Sort") {
            // filterController.selectedSort;
            openOptionSheet("Sort");
          } else if (title == "Category") {
            // filterController.selectedCategory;
            openOptionSheet("Category");
          } else if (title == "Gender") {
            // filterController.selectedGender;
          openOptionSheet("Gender");
          }
        },
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Flexible(
              child: Text(title, overflow: TextOverflow.ellipsis, maxLines: 1),
            ),
            SizedBox(width: 4),
            Icon(Icons.keyboard_arrow_down, size: 18),
          ],
        ),
      ),
    );
  }

  List<int> favoriteItems = [];
  final ProductFilterController filterController = ProductFilterController();

  int currentIndex = 0;

  final List<Widget> pages = [
    HomePage(),
    CategoryPage(categoryName: "All Categories"),
    CartScreen(),
    Center(child: Text("Account Page"),)
  ];
  final List<Widget> Pages = [
    Center(child: Text("Category Page"),),
    Center(child: Text("Top Deal Page"),),
    Center(child: Text("Cart Page"),),
    Center(child: Text("Account Page"),),
  ];

  @override
  Widget build(BuildContext context) {
    return AppGradient(
      child: Scaffold(
        backgroundColor: Colors.transparent,
      
        appBar: AppBar(
          backgroundColor: Colors.transparent,
          // title: Row(
          //   children: [
          //     Text("Elite", style: TextStyle(color: Colors.black)),
          //     Text("Wear", style: TextStyle(color: Colors.black)),
          //   ],
          // ),
          leadingWidth: 215,
          leading: Padding(
            padding: EdgeInsets.all(0),
            child: Container(
              // margin: EdgeInsets.only(right: 25),
              // alignment: Alignment.centerLeft,
              width: 150,
              height: 50,
              child: Image.asset(
                "assets/images/elite-wear.png",
                fit: BoxFit.cover,
              ),
            ),
          ),
      
          // backgroundColor: Colors.white,
          elevation: 1,
          // leading: CircleAvatar(
          //   radius: 20,
          //   backgroundColor: Colors.lightGreen,
          //   child: IconButton(onPressed: () {}, icon: Icon(Icons.person)),
          // ),
          // leading: Padding(
          //   padding: const EdgeInsets.all(8.0),
          //   child: SizedBox(
          //     height: 20,
          //     width: 20,
          //     child: CircleAvatar(
          //       // backgroundImage: NetworkImage(
          //       //   "https://picsum.photos/200",
          //       // ),
          //       // child: Icon(Icons.person, color: Colors.black),
          //       // backgroundColor: Colors.amber.shade300,
          //       child: Image.asset("assets/images/img2.png"),
          //     ),
          //   ),
          // ),
          actions: [
            // TextButton(
            //   onPressed: () {},child:Text("Login",style: TextStyle(color:Colors.red)),
            // ),
            IconButton(onPressed: (){},icon:Icon(Icons.person)),
      
            // IconButton(onPressed: () {}, icon: Icon(Icons.shopping_cart)),
            Consumer<CartController>(
              builder: (context, cartController, child) {
                return Stack(
                  children: [
                    IconButton(
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (_) => CartScreen()),
                        );
                      },
                      icon: Icon(Icons.shopping_cart),
                    ),
                    if (cartController.itemCount > 0)
                      Positioned(
                        top: 6,
                        right: 6,
                        child: Container(
                          padding: EdgeInsets.all(4),
                          decoration: BoxDecoration(
                            color: Colors.red,
                            shape: BoxShape.circle,
                          ),
                          child: Text(
                            cartController.itemCount.toString(),
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 10,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                  ],
                );
              },
            ),
          ],
        ),
        body: AppGradient(
          child: SafeArea(
            child: RefreshIndicator(
              onRefresh: _refreshPage,
              child: Padding(
                padding: const EdgeInsets.all(0.1),
                // child: SingleChildScrollView(
                //   physics: AlwaysScrollableScrollPhysics(),
                //   scrollDirection: Axis.vertical,
                child: Column(
                  children: [
                    SizedBox(
                      width: MediaQuery.of(context).size.width * 0.97,
                      height: 57,
                      child: TextField(
                        decoration: InputDecoration(
                          fillColor: Colors.white,
                          filled: true,
                          prefixIcon: Icon(
                            Icons.search,
                            size: 20,
                            color: Colors.black,
                          ),
                          hintText: "Search by Keyword or Product ID",
                          suffixIcon: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              IconButton(
                                onPressed: () {},
                                icon: Icon(
                                  Icons.mic,
                                  size: 20,
                                  color: Colors.black,
                                ),
                              ),
                              IconButton(
                                onPressed: () {
                                  pickImageFromCamera();
                                },
                                icon: Icon(
                                  Icons.camera_alt,
                                  color: Colors.black,
                                  size: 20,
                                ),
                              ),
                            ],
                          ),
                          isDense: true,
                          visualDensity: VisualDensity.compact,
                          contentPadding: EdgeInsets.symmetric(
                            horizontal: 100,
                            vertical: 6.0,
                          ),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(15),
                            borderSide: BorderSide(
                              color: Colors.black,
                              style: BorderStyle.solid,
                            ),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderSide: BorderSide(
                              color: Colors.black,
                              style: BorderStyle.solid,
                            ),
                            borderRadius: BorderRadius.circular(15),
                          ),
                        ),
                      ),
                    ),
                    Expanded(
                      child: SingleChildScrollView(
                        physics: AlwaysScrollableScrollPhysics(),
                        child: Column(
                          children: [
                            SizedBox(height: 10),
                            Container(
                              margin: EdgeInsets.only(left: 12),
                              height:80,
      
                              child: GridView.builder(
                                scrollDirection: Axis.horizontal,
                                itemCount: categories.length,
                                gridDelegate:
                                    SliverGridDelegateWithFixedCrossAxisCount(
                                      crossAxisCount: 1,
                                      // 2 rows
                                      mainAxisSpacing: 10,
                                      crossAxisSpacing: 10,
                                      childAspectRatio: 1.2,
                                      mainAxisExtent: 85,
                                    ),
                                itemBuilder: (context, index) {
                                  return GestureDetector(
                                    // onTap: () {
                                    //   Navigator.push(
                                    //     context,
                                    //     MaterialPageRoute(
                                    //       builder: (_) => CategoryPage(
                                    //         categoryName: categories[index].name,
                                    //       ),
                                    //     ),
                                    //   );
                                    // },
                                    onTap: (){
                                      print(categories[index].name);
                                      Navigator.push(
                                          context,
                                          MaterialPageRoute(
                                              builder:(_)=>CategoryPage(
                                                  categoryName: categories[index].name
                                              )
                                          )
                                      );
                                    },
                                    child: Column(
                                      mainAxisAlignment: MainAxisAlignment.center,
                                      children: [
                                        Container(
                                          width: 70,
                                          height: 50,
                                          decoration: BoxDecoration(
                                            color: Colors.black,
                                            borderRadius: BorderRadius.only(
                                              topLeft: Radius.circular(50),
                                              topRight: Radius.circular(50),
                                              bottomLeft: Radius.circular(10),
                                              bottomRight: Radius.circular(10),
                                            ),
      
                                            image: DecorationImage(
                                              image: NetworkImage(
                                                categories[index].image,
                                              ),
                                              fit: BoxFit.cover,
                                            ),
                                          ),
                                        ),
      
                                        SizedBox(height: 6),
                                        SizedBox(
                                          width: 70,
                                          child: Text(
                                            categories[index].name,
                                            style: const TextStyle(
                                              fontSize: 11,
                                              fontWeight: FontWeight.bold,
                                              fontFamily: 'Poppins',
                                              color: Colors.black,
                                            ),
                                            textAlign: TextAlign.center,
                                            maxLines: 1,
                                            overflow: TextOverflow.ellipsis,
                                          ),
                                        ),
                                      ],
                                    ),
                                  );
                                },
                              ),
      
                            ),
                            SizedBox(height: 5),
                            Container(
                              width: MediaQuery.of(context).size.width * 0.96,
                              padding: EdgeInsets.all(5),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.start,
                                crossAxisAlignment: CrossAxisAlignment.center,
      
                                // children: [
                                //   _buildFilterButton('Sort'),
                                //   _buildFilterButton('Category'),
                                //   _buildFilterButton('Gender'),
                                //   _buildFilterButton('Filters'),
                                // ],
                                children: [
                                  Expanded(child: _buildFilterButton('Sort')),
                                  Expanded(child: _buildFilterButton('Category')),
                                  Expanded(child: _buildFilterButton('Gender')),
                                  Expanded(child: _buildFilterButton('Filters')),
                                ],
                              ),
                            ),
      
      
                            Padding(
                              padding: EdgeInsets.all(10),
                              child: Container(
                                height: 120,
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(15),
                                  color: Colors.black,
                                  image: DecorationImage(
                                    image: AssetImage("assets/images/banner1.png"),
                                    fit: BoxFit.cover,
                                    filterQuality: FilterQuality.high,
                                  ),
                                ),
                              ),
                            ),
      
                            Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: GridView.builder(
                                shrinkWrap: true,
                                itemCount: filteredProducts.length,
                                physics: NeverScrollableScrollPhysics(),
                                gridDelegate:
                                    SliverGridDelegateWithFixedCrossAxisCount(
                                      crossAxisCount: 2,
                                      childAspectRatio: 0.75,
                                      crossAxisSpacing: 5,
                                      mainAxisSpacing: 5,
                                    ),
                                itemBuilder: (context, index) {
                                  final product = filteredProducts[index];
                                  // double priceDifferencePercentage = ((Product.discount - Product.price) / Product.price) * 100;
                                  int discountPercentage =
                                      (((product.price - product.discount) /
                                                  product.price) *
                                              100)
                                          .round();
                                  String differenceText = "$discountPercentage%";
      
                                  return GestureDetector(
                                    onTap: () {
                                      Navigator.push(
                                        context,
                                        MaterialPageRoute(
                                          builder: (context) =>
                                              ProductDetailsPage(product: product),
                                        ),
                                      );
                                    },
                                      child: Card(
                                        elevation: 5,
                                        child: Container(
                                          decoration: BoxDecoration(
                                            color: Colors.white,
                                            borderRadius: BorderRadius.circular(10),
      
                                            boxShadow: [
                                              BoxShadow(
                                                color: Colors.grey.shade300,
                                                blurRadius: 5,
                                              ),
                                            ],
                                          ),
                                          child: Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              Stack(
                                                children: [
                                                  ClipRRect(
                                                    child:
                                                    Image.network(
                                                      product.image[0],
                                                      width: double.infinity,
                                                      height: 150,
                                                      fit: BoxFit.cover,
                                                    ),
      
                                                  ),
                                                  Positioned(
                                                    top: 8,
                                                    right: 8,
      
                                                    child: InkWell(
                                                      // onTap: (){
                                                      //   setState(() {
                                                      //     if (favoriteItems.contains(
                                                      //         index)) {
                                                      //       favoriteItems.remove(
                                                      //           index);
                                                      //     } else {
                                                      //       favoriteItems.add(index);
                                                      //     }
                                                      //   },
                                                      onTap: () {
                                                        setState(() {
                                                          if (favoriteItems.contains(
                                                            index,
                                                          )) {
                                                            favoriteItems.remove(
                                                              index,
                                                            );
                                                          } else {
                                                            favoriteItems.add(index);
                                                          }
                                                        });
                                                      },
      
                                                      child: CircleAvatar(
                                                        radius: 16,
      
                                                        backgroundColor: Colors.white
                                                            .withOpacity(0.9),
                                                        child: Icon(
                                                          favoriteItems.contains(
                                                                index,
                                                              )
                                                              ? Icons.favorite
                                                              : Icons.favorite_border,
                                                          color: Colors.red,
                                                          size: 18,
                                                        ),
                                                      ),
                                                    ),
                                                  ),
                                                ],
                                              ),
      
                                              SizedBox(height:5),
                                              Padding(
                                                padding: const EdgeInsets.only(left:8.0),
                                                child: Text(
                                                  product.name,
                                                  style: TextStyle(
                                                    overflow: TextOverflow.ellipsis,
                                                    fontWeight: FontWeight.bold,
                                                    fontSize: 15,
                                                  ),
                                                ),
                                              ),
                                              SizedBox(height:1),
                                              Padding(
                                                padding: const EdgeInsets.only(left:8.0,right:20.0),
                                                child: Text(
                                                  product.description.toString(),
                                                  maxLines: 1,
                                                  style: TextStyle(
                                                    fontSize: 13,
                                                    color: Colors.grey.shade600,
                                                    overflow: TextOverflow.ellipsis,
                                                  ),
                                                ),
                                              ),
                                              SizedBox(height:3),
                                              Row(
                                                mainAxisAlignment:
                                                    MainAxisAlignment.start,
                                                children: [
                                                  Padding(
                                                    padding: const EdgeInsets.only(
                                                      left: 8.0,
                                                    ),
                                                    child:Text(
                                                      "₹${product.price.toString()}  ",
                                                      style: TextStyle(
                                                        decoration:
                                                        TextDecoration.lineThrough,
                                                        decorationColor:
                                                        Colors.grey.shade500,
                                                        decorationThickness: 2,
                                                        fontWeight: FontWeight.bold,
                                                        fontSize: 14,
                                                        color: Colors.grey.shade600,
                                                      ),
                                                    ),
                                                  ),
      
                                                  Text(
                                                    "₹${product.discount.toString()} ",
                                                    style: TextStyle(
                                                      fontWeight: FontWeight.bold,
                                                      color: Colors.black,
                                                      fontSize: 13,
                                                    ),
                                                  ),
      
      
                                                    Text(
                                                      "$differenceText off",
                                                      style: TextStyle(
                                                        fontWeight: FontWeight.bold,
                                                        color: Colors.orangeAccent.shade400,
                                                        fontSize: 11,
                                                      ),
                                                    ),
      
                                                ],
                                              ),
                                              SizedBox(height: 5),
      
                                            ],
                                          ),
                                        ),
                                      ),
                                  );
                                },
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      
        // bottomNavigationBar: BottomNavigationBar(
        //
        //     currentIndex: currentIndex,
        //     type: BottomNavigationBarType.fixed,
        //     selectedItemColor: Colors.pink.shade200,
        //     unselectedItemColor: Colors.black,
        //     backgroundColor: Colors.white,
        //     onTap: (index){
        //       setState(() {
        //         currentIndex = index;
        //       });
        //     },
        //     items: const [
        //       BottomNavigationBarItem(
        //           icon: Icon(Icons.border_all_sharp),
        //           label: "Category",
        //       ),BottomNavigationBarItem(
        //           icon: Icon(Icons.local_offer),
        //           label: "Top Deals"
        //       ),BottomNavigationBarItem(
        //           icon: Icon(Icons.shopping_cart),
        //           label: "Cart"
        //       ),BottomNavigationBarItem(
        //           icon: Icon(Icons.person),
        //           label: "Account"
        //       ),
        //
        //     ]),
        //
      ),
    );
  }
}

class ProductDetailsPage extends StatelessWidget {
  final Product product;
  late final ProductImageCarousel productImageCarousel = ProductImageCarousel(images: product.image,);


  ProductDetailsPage({super.key, required this.product});

  late int discountPercentage =
  (((product.price - product.discount) /
      product.price) *
      100)
      .round();
  late String differenceText = "$discountPercentage%";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(product.name)),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
          //   Image.network(
          //     product.image[],
          //     width: double.infinity,
          //     height: 300,
          //     fit: BoxFit.cover,
          //   ),
            ProductImageCarousel(images:product.image),
            // CachedNetworkImage(
            //   imageUrl: product.image,
            //   fit: BoxFit.cover,
            //   height: 300,
            //   width: double.infinity,
            // ),
            SizedBox(height: 16),

            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Name
                  Text(
                    product.name,
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                  //
                  // SizedBox(height: 10),
                  // Text(
                  //   product.description ?? "No Description Available",
                  //   style: TextStyle(fontSize: 16),
                  //   softWrap: true,
                  // ),
                  // SizedBox(height: 10),
                  SizedBox(height: 10),

                  Text(
                    product.description.toString(),
                    maxLines: 1,
                    style: TextStyle(
                      fontSize: 14,
                      overflow: TextOverflow.ellipsis,
                      color:Colors.grey.shade900,
                    ),
                  ),

                  SizedBox(height: 10),

                  Row(
                    children: [
                      // Price
                      Text(
                        "₹${product.price}",
                        style: TextStyle(
                          decoration: TextDecoration.lineThrough,
                          decorationColor: Colors.grey.shade500,
                          decorationThickness: 2,
                          fontSize: 20,
                          color: Colors.black,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      SizedBox(width: 10,),

                      // Discount
                      Text(
                        " ₹${product.discount}",
                        style: TextStyle(fontSize: 16),
                      ),
                      SizedBox(width: 10,),
                      Text(
                        "$differenceText off",
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 15,
                          color: Colors.grey.shade600,
                        ),
                      ),
                    ],
                  ),

                  // Text(
                  //   "${product.discount.toString()}=" "${discountPercentage}%off",
                  //   style: TextStyle(
                  //     fontWeight: FontWeight.bold,
                  //     color: Colors.grey.shade600,
                  //   ),
                  // ),


                  // Rating
                  // Row(
                  //   children: [
                  //     Icon(Icons.star, color: Colors.orange, size: 20),
                  //     SizedBox(width: 5),
                  //     Text("${product.rating} Rating"),
                  //   ],
                  // ),

                  // SizedBox(height: 30),

                  // Add to Cart Button
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        elevation: 10,
                        shadowColor: Colors.pink,
                        backgroundColor: Colors.black,
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                      onPressed: () {
                        final cart = context.read<CartController>();
                        cart.addToCart(product);

                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text("Added to Cart"),
                            duration: Duration(seconds: 1),
                          ),
                        );
                      },
                      child: Text("Add to Cart"),
                    ),
                  ),

                  SizedBox(height: 20),

                  // Add to Cart Button
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        surfaceTintColor: Colors.white,
                        splashFactory: NoSplash.splashFactory,
                        elevation: 10,
                        shadowColor: Colors.pink,
                        backgroundColor: Colors.black,
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: .circular(10),
                        ),
                      ),
                      onPressed: () {},
                      child: Text("Buy"),
                    ),
                  ),
                ],
              ),
            ),
            ],
        ),
      ),

    );
  }
}

// class Product {
//   final String name;
//   final String image;
//   final int price;
//   final double rating;
//   final int discount;
//
//   Product({
//     required this.name,
//     required this.image,
//     required this.price,
//     required this.rating,
//     required this.discount,
//   });
// }
class Product {
  final String name;
  final List<String> image;
  final int price;
  // final double rating;
  final int discount;
  final String category;
  final String gender;
  final String? description;

  Product({
    required this.name,
    required this.image,
    required this.price,
    // required this.rating,
    required this.discount,
    required this.category,
    required this.gender,
    required this.description,
  });
}

class Category {
  final String name;
  final String image;

  Category({required this.name, required this.image});
}
class CategoryModel {
  final int id;
  final String title;
  final bool status;

  CategoryModel({
    required this.id,
    required this.title,
    required this.status,
  });

  factory CategoryModel.fromJson(Map<String, dynamic> json) {
    return CategoryModel(
      id: json["id"],
      title: json["title"],
      status: json["status"],
    );
  }
}

class ProductFilterController {
  String selectedSort = "";
  String selectedGender = "";
  String selectedCategory = "";

  List<Product> applyFilters(List<Product> products) {
    List<Product> temp = List.from(products);

    // CATEGORY FILTER
    if (selectedCategory.isNotEmpty) {
      temp = temp.where((p) => p.category == selectedCategory).toList();
    }

    // GENDER FILTER
    if (selectedGender.isNotEmpty) {
      temp = temp
          .where(
            (p) =>
                p.gender == selectedGender ||
                p.gender == "Unisex" ||
                p.gender == "Men & Women",
          )
          .toList();
    }

    // SORT FILTER
    if (selectedSort == "Price Low to High") {
      temp.sort((a, b) => a.price.compareTo(b.price));
    }

    if (selectedSort == "Price High to Low") {
      temp.sort((a, b) => b.price.compareTo(a.price));
    }

    return temp;
  }

  void clearFilters() {
    selectedSort = "";
    selectedGender = "";
    selectedCategory = "";
  }
}
