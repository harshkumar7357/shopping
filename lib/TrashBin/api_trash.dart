// // // import 'dart:convert';
// // // import 'package:flutter/material.dart';
// // // import 'package:http/http.dart' as http;
// // // import 'package:eckart_clone/screens/login_page.dart';
// // //
// // // import '../gradient_designs/app_gradient.dart';
// // // import '../screens/homepage.dart';
// // //
// // // class LoginApi {
// // //   Future<void> loginUser (dynamic number,dynamic password) async {
// // //     final response = await http.post(Uri.parse("https://quickmed.technoderivation.com/elite-wear-app/api/admin/login"),
// // //     headers: {"Content-Type": "application/json"},
// // //     body:jsonEncode({
// // //       "Number":number.text,
// // //       "password":password.text,
// // //     }),
// // //     );
// // //
// // //     final data = jsonDecode(response.body);
// // //
// // //     if (data ['success'] == true){
// // //       Navigator.pushReplacement(
// // //         context,
// // //         MaterialPageRoute(
// // //           builder: (context) => AppGradient(child: HomePage()),
// // //         ),
// // //       );
// // //
// // //     }else{
// // //       ScaffoldMessenger.of(context).showSnackBar(
// // //         SnackBar(
// // //           content: Text("Login Failed"),
// // //         )
// // //       );
// // //     }
// // //
// // //   }
// // // }
// // // import 'dart:convert';
// // // import 'package:flutter/material.dart';
// // // import 'package:http/http.dart' as http;
// // // import '../screens/homepage.dart';
// // // import '../services/storage_service.dart';
// // //
// // // class LoginApi {
// // //   Future<void> loginUser(BuildContext context,
// // //       String number,
// // //       String password,) async {
// // //     var url = Uri.parse(
// // //       "https://quickmed.technoderivation.com/elite-wear-app/api/admin/login",
// // //     );
// // //
// // //     var response = await http.post(
// // //       url,
// // //       headers: {"Content-Type": "application/json"},
// // //       body: jsonEncode({"number": number, "password": password}),
// // //     );
// // //
// // //     var data = jsonDecode(response.body);
// // //
// // //     if (data["success"] == true) {
// // //       Navigator.push(
// // //         context,
// // //         MaterialPageRoute(builder: (context) => HomePage()),
// // //       );
// // //     }
// // //     if (data["token"] != null) {
// // //       await StorageService.saveToken(data["token"]);
// // //     }
// // //
// // //     else {
// // //       ScaffoldMessenger.of(
// // //         context,
// // //       ).showSnackBar(const SnackBar(content: Text("Login Failed")));
// // //     }
// // //   }
// // // }
// // //
// // // class ApiClient {
// // //   static Future<http.Response> post(
// // //     String url,
// // //     Map<String, dynamic> body,
// // //   ) async {
// // //     String? token = await StorageService.getToken();
// // //
// // //     return http.post(
// // //       Uri.parse(url),
// // //       headers: {
// // //         "Content-Type": "application/json",
// // //         "Authorization": "Bearer $token",
// // //       },
// // //       body: jsonEncode(body),
// // //     );
// // //   }
// // // }
// // import 'dart:convert';
// // import 'package:flutter/material.dart';
// // import 'package:http/http.dart' as http;
// // import 'package:shared_preferences/shared_preferences.dart';
// //
// // class LoginApi {
// //
// //   Future<bool> loginUser(
// //       BuildContext context,
// //       String number,
// //       String password,
// //       ) async {
// //
// //     try {
// //
// //       var url = Uri.parse(
// //           "https://quickmed.technoderivation.com/elite-wear-app/api/admin/login");
// //
// //       var response = await http.post(
// //         url,
// //         body: {
// //           "mobile": number,
// //           "password": password
// //         },
// //       );
// //
// //       var data = jsonDecode(response.body);
// //
// //       if (response.statusCode == 200 && data["status"] == true) {
// //
// //         // SAVE TOKEN
// //         SharedPreferences prefs = await SharedPreferences.getInstance();
// //         await prefs.setString("token", data["token"]);
// //
// //         ScaffoldMessenger.of(context).showSnackBar(
// //           const SnackBar(content: Text("Login Successful")),
// //         );
// //
// //         return true;
// //
// //       } else {
// //
// //         ScaffoldMessenger.of(context).showSnackBar(
// //           SnackBar(content: Text(data["message"] ?? "Login Failed")),
// //         );
// //
// //         return false;
// //       }
// //
// //     } catch (e) {
// //
// //       ScaffoldMessenger.of(context).showSnackBar(
// //         const SnackBar(content: Text("Server Error")),
// //       );
// //
// //       return false;
// //     }
// //   }
// // }
// import 'package:dio/dio.dart';
// import 'package:shared_preferences/shared_preferences.dart';
//
// class ApiService {
//
//   final Dio _dio = Dio(
//     BaseOptions(
//       baseUrl: "https://quickmed.technoderivation.com/elite-wear-app/api/admin/login",
//       connectTimeout: const Duration(seconds: 10),
//       receiveTimeout: const Duration(seconds: 10),
//     ),
//   );
//
//   // LOGIN API
//   Future<bool> login(String email, String password) async {
//     try {
//
//       Response response = await _dio.post(
//         "login",
//         data: {
//           "email": email,
//           "password": password
//         },
//       );
//
//       if (response.statusCode == 200) {
//
//         String token = response.data["token"];
//
//         // Save token
//         SharedPreferences prefs = await SharedPreferences.getInstance();
//         await prefs.setString("token", token);
//         print(token);
//
//         return true;
//       }
//
//       return false;
//
//     } catch (e) {
//       print(e);
//       return false;
//     }
//   }
//
//   // GET TOKEN
//   Future<String?> getToken() async {
//
//     SharedPreferences prefs = await SharedPreferences.getInstance();
//     return prefs.getString("token");
//
//   }
//
//   // LOGOUT
//   Future<void> logout() async {
//
//     SharedPreferences prefs = await SharedPreferences.getInstance();
//     await prefs.remove("token");
//
//   }
//
//   // Example Protected API
//   Future<Response?> getProducts() async {
//
//     String? token = await getToken();
//
//     try {
//
//       Response response = await _dio.get(
//         "products",
//         options: Options(
//           headers: {
//             "Authorization": "Bearer $token"
//           },
//         ),
//       );
//
//       return response;
//
//     } catch (e) {
//       print(e);
//       return null;
//     }
//   }
//   // final Dio _dios = Dio(
//   //   BaseOptions(
//   //     baseUrl: "https://yourapi.com/api/",
//   //   ),
//   // );
//   //
//   // // GET TOKEN
//   // Future<String?> getToke() async {
//   //   SharedPreferences prefs = await SharedPreferences.getInstance();
//   //   return prefs.getString("token");
//   // }
//   //
//   // // LOGOUT FUNCTION
//   // Future<void> logou() async {
//   //   try {
//   //     String? token = await getToken();
//   //
//   //     // Optional: Call logout API
//   //     await _dio.post(
//   //       "logout",
//   //       options: Options(
//   //         headers: {
//   //           "Authorization": "Bearer $token"
//   //         },
//   //       ),
//   //     );
//   //   } catch (e) {
//   //     print("Logout API error: $e");
//   //   }
//   //
//   //   // Remove token locally
//   //   SharedPreferences prefs = await SharedPreferences.getInstance();
//   //   await prefs.remove("token");
//   // }
//
//


// final ApiService apiService = ApiService();
//   bool isLoading = false;
//
//   loginUser() async {
//     if (_formKey.currentState!.validate()) {
//     setState(() {
//       isLoading = true;
//     });
//     bool success = await apiService.login(number.text, password.text);
//     print(success);
//     setState(() {
//       isLoading = false;
//     });
// if (success) {
//   Navigator.pushReplacement(
//       context,
//       MaterialPageRoute(
//         builder: (context) => MainNavigation(),
//
//       )
//   );
//   print(success);
// }
// }else{
//   ScaffoldMessenger.of(context).showSnackBar(
//     const SnackBar(content: Text("Login Failed")),
//   );
// }
//
//
//   }