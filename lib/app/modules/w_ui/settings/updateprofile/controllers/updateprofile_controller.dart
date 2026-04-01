import 'package:buy_nest/app/modules/w_ui/settings/updateprofile/service/updateService.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class UpdateprofileController extends GetxController {
  //TODO: Implement UpdateprofileController
  Updateservice updateservice = Updateservice();
  RxBool ispassword = RxBool(false);
  final usernameclt = TextEditingController();
  final emailclt = TextEditingController();
  final passwordclt = TextEditingController();
  RxBool isloding = RxBool(false);

  void toggalepassword() {
    ispassword.value = !ispassword.value;
  }

  Future<void> getupdate() async {
    try {
      ispassword.value = true;
      await updateservice.getUpdateprofile(
        usernameclt.text,
        emailclt.text,
        passwordclt.text,
      );


    } catch (e) {
      Exception(e.toString());
    } finally {
      ispassword.value = false;
    }
  }

  @override
  void onInit() {
    // TODO: implement onInit
    getupdate();
    super.onInit();
  }
}
