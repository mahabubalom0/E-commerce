import 'package:get/get.dart';

import '../controllers/loin_controller.dart';

class LoinBinding extends Bindings {
  @override
  void dependencies() {
    Get.put(LoinController());

  }
}
