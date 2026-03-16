
import 'package:curved_navigation_bar/curved_navigation_bar.dart';
import 'package:eckart_clone/admin/size_page.dart';
import 'package:eckart_clone/admin/color_page.dart';
import 'package:flutter/material.dart';
import 'ProductPage.dart';
import 'category.dart';

class AdminPage extends StatefulWidget{
  const AdminPage({super.key});
  @override
  State<AdminPage> createState() => AdminPageState();
}
class AdminPageState extends State<AdminPage> {

  int selectedIndex = 0;

  final List<Widget> pages = [
    // const Center(child: Text("Category Page")),
    // const Center(child: Text("Size Page")),
    // const Center(child: Text("Color Page")),
    // const Center(child: Text("Product Page")),
    Categorypage(),
    Sizepage(),
    ColorPage(),
    Productpage(),
  ];

  final List<IconData> icons = [
    Icons.category,
    Icons.straighten,
    Icons.color_lens,
    Icons.shopping_bag,
  ];

  final List<String> labels = [
    "Category",
    "Size",
    "Color",
    "Product",
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xffE5f3f3),

      body: pages[selectedIndex],
      bottomNavigationBar: CurvedNavigationBar(
        index: selectedIndex,
        height: 65,
        backgroundColor: Colors.transparent,
        color: Color(0xff1f5e6d),
        animationDuration: Duration(milliseconds: 400),
        animationCurve: Curves.easeInOut,
        items: const [
          Icon(Icons.category, color: Colors.white),
          Icon(Icons.straighten, color: Colors.white),
          Icon(Icons.color_lens, color: Colors.white),
          Icon(Icons.shopping_bag, color: Colors.white),
        ],
        onTap: (index) {
          setState(() {
            selectedIndex = index;
          });
        },
      ),
    );
  }
}
