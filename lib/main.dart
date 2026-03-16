import 'package:eckart_clone/gradient_designs/logingradient.dart';
import 'package:eckart_clone/screens/bottom.dart';
import 'package:eckart_clone/screens/homepage.dart';
import 'package:eckart_clone/screens/login_page.dart';
import 'package:eckart_clone/services/auth_check.dart';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'admin/admin_page.dart';
import 'utilities/cart_controller.dart';

void main() {
  // WidgetsFlutterBinding.ensureInitialized();
  // final customCacheManager = CacheManager(
  //   Config(
  //    'shopping app cache',
  //     stalePeriod: const Duration(days: 7),
  //     maxNrOfCacheObjects: 100,
  //   ),
  // );
  runApp(
    ChangeNotifierProvider(
      create: (context) => CartController(),
      child: MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  MyApp({super.key});
  Future<bool> checkLogin() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String? token = prefs.getString("token");

    return token != null;
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: FutureBuilder(
        future: checkLogin(),
        builder: (context, snapshot) {
          if (!snapshot.hasData) {
            return Center(child: CircularProgressIndicator());
          }
          if (snapshot.hasData == true) {
            print(snapshot.data);
            return MainNavigation();
          } else {
            return LoginPage();
          }
        },
      ),

      // home: MainNavigation(),
      // home: AdminPage(),
      // home:AuthCheck(),
      // home:LoginGradient(child: LoginPage()),
      // theme:
      // ThemeData(
      //   primaryColor: Colors.pink
      // ),
      // color:Colors.amberAccent.shade400
    );
  }
}
