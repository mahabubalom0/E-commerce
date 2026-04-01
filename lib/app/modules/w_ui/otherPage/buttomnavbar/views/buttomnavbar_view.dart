import 'package:buy_nest/app/data/allcolors.dart';
import 'package:curved_navigation_bar/curved_navigation_bar.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../home/views/home_view.dart';
import '../../../settings/settings/views/settings_view.dart';
import '../controllers/buttomnavbar_controller.dart';

class ButtomnavbarView extends GetView<ButtomnavbarController> {
  const ButtomnavbarView({super.key});

  @override
  Widget build(BuildContext context) {
    // pages list
    final pages = [HomeView(), SettingsView()];

    return Scaffold(
      body: Obx(() => pages[controller.currentIndex.value]), // reactive page
      bottomNavigationBar: CurvedNavigationBar(
        backgroundColor: Colors.blueAccent,
        color: Allcolors.redcolor,
        animationCurve: Curves.ease,

        items: <Widget>[
          Icon(Icons.home, size: 30, color: Allcolors.whiteColorS),
          Icon(Icons.compare_arrows, size: 30, color: Allcolors.whiteColorS),
        ],
        onTap: (index) {
          controller.currentIndex.value = index;
        },
      ),
    );
  }
}
