import 'package:buy_nest/app/routes/app_pages.dart';
import 'package:get/get.dart';

class SplashController extends GetxController {
  //TODO: Implement SplashController

  @override
  void onInit() {
    Future.delayed(Duration(seconds: 2),(){
      Get.toNamed(Routes.HOME);
    });
    super.onInit();
  }


}
