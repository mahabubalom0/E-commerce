import 'package:get/get.dart';

class ButtomnavbarController extends GetxController {
  //TODO: Implement ButtomnavbarController

  var currentIndex = 1.obs; // reactive variable

  void changeIndex(int index) {
    currentIndex.value = index;
  }
}
