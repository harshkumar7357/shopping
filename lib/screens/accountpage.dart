import 'package:eckart_clone/screens/login_page.dart';
import 'package:flutter/material.dart';

import '../api_service/loginApi.dart';

class AccountPage extends StatefulWidget {
  const AccountPage({super.key});
  @override
  State<AccountPage> createState() => _AccountPageState();
}

class _AccountPageState extends State<AccountPage> {
  // final ApiService apiService = ApiService();
  //
  // logou(BuildContext context) async {
  //   await apiService.logout();
  //
  //   Navigator.pushAndRemoveUntil(
  //     context,
  //     MaterialPageRoute(builder: (_) => LoginPage()),
  //     (route) => false,
  //   );
  // }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: ElevatedButton(
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => LoginPage()),
            );
          },
          child: Text("Logout"),
        ),
      ),
    );
  }
}
