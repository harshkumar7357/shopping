// import 'dart:convert';
// import '../models/product_model.dart';
// import 'package:http/http.dart' as http;
//
// import '../screens/homepage.dart';
//
// class ProductApi {
//
//   static const String baseUrl = "http://10.0.2.2:5000/api";
//
//   static Future<dynamic> get(String endpoint) async {
//
//     final response = await http.get(Uri.parse("$baseUrl/$endpoint"));
//
//     return jsonDecode(response.body);
//
//   }
//
//   static Future<dynamic> post(String endpoint, Map body) async {
//
//     final response = await http.post(
//       Uri.parse("$baseUrl/$endpoint"),
//       headers: {"Content-Type":"application/json"},
//       body: jsonEncode(body),
//     );
//
//     return jsonDecode(response.body);
//
//   }
//
// }
//
// class ProductService {
//
//   static Future<List<Product>> getProducts(int page) async {
//
//     final data = await http.get("products?page=$page" as Uri);
//
//     List list = data['products'];
//
//     return list.map((e)=>Product.fromJson(e)).toList();
//
//   }
//
//   static Future addProduct(Map body) async {
//
//     return await ProcuctApi.post("products/add", body);
//
//   }
//
// }
