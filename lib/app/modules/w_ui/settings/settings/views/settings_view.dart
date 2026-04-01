import 'package:buy_nest/app/data/allcolors.dart';
import 'package:flutter/material.dart';

import 'package:get/get.dart';

import '../../../../../routes/app_pages.dart';
import '../controllers/settings_controller.dart';

class SettingsView extends GetView<SettingsController> {
  const SettingsView({super.key});
  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Settings",
          style: TextStyle(
            fontSize: 21,
            color: Allcolors.blackcolor,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
      ),
      body: Container(
        height: size.height,
        width: size.width,
        child: Column(
          children: [
            Card(
              child: ListTile(
                onTap: () {
                  Get.toNamed(Routes.SETTINGS + Routes.UPDATEPROFILE);
                },
                leading: Icon(
                  Icons.update,
                  size: 30,
                  color: Allcolors.blackcolor,
                ),
                title: Text("Update Profile"),
                subtitle: Text("Yours profile updated"),

                trailing: Icon(
                  Icons.arrow_forward_ios_outlined,
                  size: 30,
                  color: Allcolors.blackcolor,
                ),
              ),
            ),
            Card(
              child: ListTile(
                onTap: () {
                  // Get.toNamed(Routes.SETTINGS + Routes.DELETE);
                },
                leading: Icon(
                  Icons.delete,
                  size: 30,
                  color: Allcolors.blackcolor,
                ),
                title: Text("Delete Profile"),
                subtitle: Text("Yours profile deleted"),

                trailing: Icon(
                  Icons.arrow_forward_ios_outlined,
                  size: 30,
                  color: Allcolors.blackcolor,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
