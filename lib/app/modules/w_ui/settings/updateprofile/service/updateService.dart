import 'dart:convert';

import 'package:buy_nest/app/data/app_component.dart';
import 'package:http/http.dart' as http;

class Updateservice {
  String url = "${AppComponent.baseurl}${AppComponent.updateurl}";
  int userid = 1;

  getUpdateprofile(String username, String email, String password) async {
    Map body = {"username": username, "email": email, "password": password};
    final responce = await http.put(
      Uri.parse(url + userid.toString()),
      body: jsonEncode(body),
    );
    if (responce.statusCode == 200 || responce.statusCode == 201) {
      final data = jsonDecode(responce.body);

      return data;
    }
    else{
      print("yours profile not updated");
    }
  }
}
