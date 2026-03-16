// import 'dart:convert';
//
// import "package:http/http.dart" as http;
// import '../screens/homepage.dart' hide CategoryModel;
//
// class CategoriesApi {
//     static Future<List<CategoryModel>> fetchCategories() async {
//      final response = await http.get(Uri.parse("https://slighting-forest-murmurlessly.ngrok-free.dev/api/categories/"));
//      if (response.statusCode == 200) {
//        List data = json.decode(response.body);
//        return data.map((e) => CategoryModel.fromJson(e)).toList();
//      }else{
//        throw Exception("Failed to load categories");
//      }
//     }
// }
//
// import 'dart:convert';
// import 'package:http/http.dart' as http;
// import 'package:shared_preferences/shared_preferences.dart';
//
// class CategoryApi {
//
//   Future<List<dynamic>> getCategories() async {
//
//     SharedPreferences prefs = await SharedPreferences.getInstance();
//     String? token = prefs.getString("token");
//
//     final response = await http.get(
//       Uri.parse("https://yourapi.com/api/categories"),
//       headers: {
//         "Authorization": "Bearer $token"
//       },
//     );
//
//     if (response.statusCode == 200) {
//       return jsonDecode(response.body)["data"];
//     } else {
//       throw Exception("Failed to load categories");
//     }
//
//   }
// }

import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import 'package:eckart_clone/utilities/useWidget.dart';

class CategoryService {
  //
  // static Future<List<dynamic>> fetchCategories() async {
  //
  //   SharedPreferences prefs = await SharedPreferences.getInstance();
  //   String? token = prefs.getString("token");
  //
  //   print("Saved Token: $token");
  //
  //   if (token == null) {
  //     throw Exception("Token not found. Login again.");
  //   }
  //
  //   final response = await http.get(
  //     Uri.parse(Usewidget.adminCategories),
  //     headers: {
  //       "Accept": "application/json",
  //       "Authorization": "Bearer $token",
  //     },
  //   );
  //
  //   print("Status Code: ${response.statusCode}");
  //   print("Body: ${response.body}");
  //
  //   if (response.statusCode == 200) {
  //
  //     final decoded = jsonDecode(response.body);
  //
  //     return decoded["data"];
  //
  //   } else {
  //
  //     throw Exception("Failed to load categories");
  //
  //   }
  // }

  static Future<List<dynamic>> fetchCategories() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String? token = prefs.getString("token");

    final response = await http.get(
      Uri.parse(
        "https://quickmed.technoderivation.com/elite-wear-app/api/admin/categories",
      ),
      headers: {"Accept": "application/json", "Authorization": "Bearer $token"},
    );

    print("Status Code: ${response.statusCode}");
    print("Body: ${response.body}");

    if (response.statusCode == 200) {
      final decoded = jsonDecode(response.body);

      // IMPORTANT FIX
      return decoded["data"]["data"];
    } else {
      throw Exception("Failed to load categories");
    }
  }
}

//
// class CategoryService {
//
//   static const String url =
//       "https://quickmed.technoderivation.com/elite-wear-app/api/admin/categories";
//
//   static Future<List<CategoryModel>> getCategories() async {
//
//     final response = await http.get(Uri.parse(url));
//
//     if (response.statusCode == 200) {
//
//       final jsonData = jsonDecode(response.body);
//
//       List data = jsonData["data"];
//
//       return data.map((e) => CategoryModel.fromJson(e)).toList();
//     }
//
//     else {
//       throw Exception("Failed to load categories");
//     }
//   }
// }
