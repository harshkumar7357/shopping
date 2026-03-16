/*
import 'package:flutter/material.dart';
import '../models/product_model.dart';
import '../screens/homepage.dart';
// import '../services/product_service.dart';

class ProductController extends ChangeNotifier {

  List<Product> products = [];

  int page = 1;

  bool loading = false;

  Future loadProducts() async {

    loading = true;
    notifyListeners();

    products = await ProductApi.getProducts(page);

    loading = false;
    notifyListeners();

  }

}
*/
