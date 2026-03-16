import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'dart:io';
import 'package:shared_preferences/shared_preferences.dart';

class LogoutApi{
  static Future <bool> logoutUser() async {

    SharedPreferences prefs = await SharedPreferences.getInstance();
    String? token = prefs.getString("token");

    final response = await http.post(Uri.parse("https://quickmed.technoderivation.com/elite-wear-app/api/admin/logout"),
    headers: {
      "Accept": "application/json",
      "Authorization": "Bearer $token"
    });

    if (kDebugMode) {
      print("Status Code : ${response.statusCode}");
    }
    if (kDebugMode) {
      print("Body : ${response.body}");
    }
    if(response.statusCode == 200){
      await prefs.clear();
      return true;
    }else{
      return false;
    }
  }
}