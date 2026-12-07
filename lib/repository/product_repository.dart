import 'dart:convert';

import 'package:flutter/services.dart';
import 'package:mobile_sales_app/business_logic/models/product.dart';

class ProductRepository {
  Future<List<Product>> fetchProductsFromAssets() async {
    final jsonString = await rootBundle.loadString('assets/products.json');
    final Map<String, dynamic> jsonMap = json.decode(jsonString);
    final List<dynamic> productsJson = jsonMap['products'];
    return productsJson.map((json) => Product.fromJson(json)).toList();
  }
}
