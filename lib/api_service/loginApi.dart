// import 'dart:convert';
// import 'dart:math';
//
// import 'package:flutter/material.dart';
// import 'package:http/http.dart' as http;
// import 'package:shared_preferences/shared_preferences.dart';
//
// import '../screens/homepage.dart';
//
// class Loginapi {
//   Future<void> loginUser(String phone,String password) async {
//     final response = await http.post(Uri.parse("https://quickmed.technoderivation.com/elite-wear-app/api/admin/login"),
//       headers: {'Content-Type': 'application/json'},
//         body: jsonDecode({
//           "phone_number": phone,
//           "password": password
//         }as String),
//     );
//     try {
//       if (response.statusCode == 200) {
//         final data = jsonDecode(response.body);
//         bool status = data['status'];
//         if (status == true) {
//           String token = data['token'];
//           SharedPreferences prefs = await SharedPreferences.getInstance();
//           await prefs.setString("token", token);
//           await prefs.setString("role", data["data"]["role"]);
//           await prefs.setString("name", data["data"]["name"]);
//
//         }else{
//           print("Login Failed : ${response.body}");
//         }
//       }
//     }catch(e) {
//       print(e.toString());
//     }
//     }
//   }
import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

class Loginapi {

  Future<bool> loginUser(String phone, String password) async {

    final response = await http.post(
      Uri.parse("https://quickmed.technoderivation.com/elite-wear-app/api/admin/login"),
      headers: {
        "Content-Type": "application/json"
      },
      body: jsonEncode({
        "phone_number": phone,
        "password": password
      }),
    );

    try {

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        bool status = data['status'];

        if (status == true) {

          String token = data['token'];

          SharedPreferences prefs = await SharedPreferences.getInstance();

          await prefs.setString("token", token);
          await prefs.setString("role", data["data"]["role"]);
          await prefs.setString("name", data["data"]["name"]);

          return true;

        } else {

          print("Login Failed : ${response.body}");
          return false;

        }

      } else {

        print("Server Error : ${response.body}");
        return false;

      }

    } catch (e) {

      print("Error : $e");
      return false;

    }
  }
}