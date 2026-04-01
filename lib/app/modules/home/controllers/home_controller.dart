import 'package:buy_nest/app/modules/home/service/productService.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../Model/productModel.dart';

class HomeController extends GetxController {
  //TODO: Implement HomeController
  Productservice productservice = Productservice();
  RxBool isloding = RxBool(false);
  RxList<PorductModel> productList = <PorductModel>[].obs;


  allproduct() async {
    try {
      isloding.value = true;
      final responce =await productservice.getProduct();
      productList.value = responce;
      print(responce);
      print("Your data successfully");
      Get.snackbar(
        "title",
        "your data succesfully ",
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.purple,
      );
    } catch (e) {
      Get.snackbar("title", "Your data unsuccessfully");
      print(e.toString());
    } finally {
      isloding.value = false;
    }
  }

  @override
  void onInit() {
    // TODO: implement onInit
    allproduct();
    super.onInit();
  }
}
