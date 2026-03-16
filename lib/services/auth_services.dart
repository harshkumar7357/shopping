//
// import 'package:shared_preferences/shared_preferences.dart';
//
// class AuthServices {
//   static Future<void>  loginUser () async {
//     final prefs = await SharedPreferences.getInstance();
//     prefs.setBool('isLoggedIn', true);
//   }
//
//
//   static Future<void> logoutUser() async {
//     final prefs = await SharedPreferences.getInstance();
//     prefs.setBool('isLoggedIn', false);
//   }
//
//
//   static Future<bool> isUserLoggedIn() async {
//     final prefs = await SharedPreferences.getInstance();
//     return prefs.getBool('isLoggedIn') ?? false;
//   }
//
//
// }

import 'package:shared_preferences/shared_preferences.dart';

class AuthService {

  static Future<void> loginUser() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool("isLoggedIn", true);
  }

  static Future<void> logoutUser() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool("isLoggedIn", false);
  }

  static Future<bool> isUserLoggedIn() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool("isLoggedIn") ?? false;
  }

}