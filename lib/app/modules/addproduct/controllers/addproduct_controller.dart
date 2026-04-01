import 'package:buy_nest/app/modules/addproduct/service/addproductService.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class AddproductController extends GetxController {
  //TODO: Implement AddproductController

  final title = TextEditingController();
  final description = TextEditingController();
  final price = TextEditingController();
  final category = TextEditingController();
  Addproductservice addproductservice = Addproductservice();

  addproduct() async {
    try {
      final request = await addproductservice.getaddProduct(
        title.text,
        description.text,
        price.text,
        category.text,
      );
      Get.snackbar(
        "",
        "Your data has been successfully",
        snackPosition: SnackPosition.BOTTOM,
      );
    } catch (e) {
      Exception(e.toString());
      Get.snackbar(
        "",
        "Something went rong ",
        snackPosition: SnackPosition.BOTTOM,
      );
    }
  }
}
