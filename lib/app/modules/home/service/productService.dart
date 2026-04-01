import 'dart:convert';

import 'package:buy_nest/app/data/app_component.dart';
import 'package:buy_nest/app/modules/home/Model/productModel.dart';
import 'package:http/http.dart' as http;

class Productservice {

  String url = "${AppComponent.baseurl}${AppComponent.producturl}";


   getProduct() async {

    final response = await http.get(Uri.parse(url));

    if (response.statusCode == 200) {

      final data = jsonDecode(response.body);
      print("this url :${url}");

     final productData =
      data.map<PorductModel>((e) => PorductModel.fromJson(e)).toList();

      return productData;

    } else {
      throw Exception("Failed to load product");
    }
  }
}