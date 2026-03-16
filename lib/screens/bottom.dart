import 'package:eckart_clone/admin/category.dart' hide CategoryPage;
import 'package:flutter/material.dart';
import 'category_page.dart';
import 'homepage.dart';
import 'topdeal.dart';
import 'accountpage.dart';

class MainNavigation extends StatefulWidget {
  const MainNavigation({super.key});

  @override
  State<MainNavigation> createState() => _MainNavigationState();
}

class _MainNavigationState extends State<MainNavigation> {

  int _currentIndex = 0;

  final List<Widget> pages = [
    HomePage(),
    TopDealPage(),
    // CategoryPage(categoryName: "All Categories",),
    CategoryPage(categoryName: 'All Categories',),
    AccountPage(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(

      body: IndexedStack(
        index: _currentIndex,
        children: pages,
      ),

      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        type: BottomNavigationBarType.shifting,
        selectedItemColor: Colors.black,
        unselectedItemColor: Colors.grey,
        showSelectedLabels: true,
        // showUnselectedLabels: true,

        onTap: (index){
          setState(() {
            _currentIndex = index;
          });
        },

        items: const [

          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: "Home",
          ),

          BottomNavigationBarItem(
            icon: Icon(Icons.local_offer),
            label: "Top Deal",
          ),

          BottomNavigationBarItem(
            icon: Icon(Icons.border_all_sharp),
            label: "Category",
          ),

          BottomNavigationBarItem(
            icon: Icon(Icons.person),
            label: "Account",
          ),

        ],
      ),
    );
  }
}