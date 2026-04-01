
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';

import '../service/authService.dart';

class LoinController extends GetxController {
  //TODO: Implement LoinController

  final usernameclt = TextEditingController();
  final emailclt = TextEditingController();
  final passwordclt = TextEditingController();
  RxBool ispassword = false.obs;
  Authservice authservice = Authservice();
  RxBool isloding = RxBool(false);

  togglePassword() {
    ispassword.value = !ispassword.value;
  }

  getlogin() async {
    try {
      isloding.value = true;
      final responce = authservice.getlogin(
        usernameclt.text,
        emailclt.text,
        passwordclt.text,
      );
      print("Get Login Succesfully ");
    } catch (e) {
      Exception(e.toString());
    } finally {
      isloding.value = false;
    }
  }

  @override
  void onInit() {
    // TODO: implement onInit
    getlogin();
    super.onInit();
  }
}
