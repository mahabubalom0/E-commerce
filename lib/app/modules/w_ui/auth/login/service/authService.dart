import 'dart:convert';

import 'package:buy_nest/app/data/app_component.dart';
import 'package:http/http.dart' as http;
import 'package:get/get.dart';

class Authservice {
  String url = "${AppComponent.baseurl}${AppComponent.loginurl}";
  getlogin(String username, String email, String password) async {
    Map body = {"username": username, "email": email, "password": password};
    final responce = await http.post(
      Uri.parse(url),
      headers: {"content_type": "application/json"},
      body: jsonEncode(body),
    );

    if (responce.statusCode == 201 || responce.statusCode == 200) {
      final data = jsonDecode(responce.body);
      return data;
    } else {
      print("Your login unsuccessfully");
    }

  }
}
