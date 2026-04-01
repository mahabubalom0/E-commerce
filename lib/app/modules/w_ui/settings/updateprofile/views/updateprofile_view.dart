import 'package:buy_nest/app/common/customeButton.dart';
import 'package:buy_nest/app/common/customeTextfiled.dart';
import 'package:buy_nest/app/data/allcolors.dart';
import 'package:buy_nest/app/routes/app_pages.dart';
import 'package:flutter/material.dart';

import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';

import '../controllers/updateprofile_controller.dart';

class UpdateprofileView extends GetView<UpdateprofileController> {
  const UpdateprofileView({super.key});
  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    return Scaffold(
      body: SingleChildScrollView(
        child: Container(
          height: size.height,
          width: size.width,
          color: Allcolors.blackcolor.withOpacity(0.3),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.all(18.0),
                child: Text(
                  "Updated \nYour Profile",
                  textAlign: TextAlign.start,
                  style: GoogleFonts.acme(
                    fontSize: 25,
                    fontWeight: FontWeight.bold,
                    color: Allcolors.purplecolor,
                    shadows: [
                      Shadow(
                        color: Allcolors.blackcolor,
                        blurRadius: 20.0,
                        offset: Offset.infinite,
                      ),
                    ],
                  ),
                ),
              ),
              Container(
                height: size.height - 650,
                width: size.width - 10,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(30),
                  color: Allcolors.whiteColorS,
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Custometextfiled(
                      controller: controller.usernameclt,
                      hinetext: "mahabubalom",
                      labeltext: "Enter Your name",
                      prefixIcon: Icon(
                        Icons.person,
                        size: 35,
                        color: Allcolors.blackcolor,
                      ),
                    ),
                    SizedBox(height: 10),
                    Custometextfiled(
                      controller: controller.emailclt,
                      hinetext: "admin@gmail.com",
                      prefixIcon: Icon(
                        Icons.email,
                        color: Allcolors.blackcolor,
                        size: 30,
                      ),
                      labeltext: "Enter Your email",
                    ),
                    SizedBox(height: 10),
                    Obx(
                      () => Custometextfiled(
                        controller: controller.passwordclt,
                        obscureText: controller.ispassword.value,
                        hinetext: "xxxxxxxx",
                        labeltext: "Enter Your Password",
                        prefixIcon: Icon(
                          Icons.password,
                          size: 30,
                          color: Allcolors.blackcolor,
                        ),
                        suffixIcon: InkWell(
                          onTap: () {
                            controller.toggalepassword();
                          },
                          child: controller.ispassword.value
                              ? Icon(
                                  Icons.visibility,
                                  size: 30,
                                  color: Allcolors.blackcolor,
                                )
                              : Icon(
                                  Icons.visibility_off,
                                  size: 30,
                                  color: Allcolors.blackcolor,
                                ),
                        ),
                      ),
                    ),
                    SizedBox(height: 10),
                    Obx(
                      () => controller.isloding.value
                          ? Center(child: CircularProgressIndicator())
                          : Customebutton(
                              boxcolor: Allcolors.primaryColor,
                              text: "Updated",
                              onTap: () {
                                if (controller.usernameclt.text.isNotEmpty &&
                                    controller.emailclt.text.isNotEmpty &&
                                    controller.passwordclt.text.isNotEmpty) {
                                  controller.getupdate();
                                  Get.toNamed(Routes.HOME);
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    SnackBar(
                                      content: Text("Your Profile Updated"),
                                    ),
                                  );
                                } else {
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    SnackBar(
                                      content: Text("Please fil up your frome"),
                                    ),
                                  );
                                }
                              },
                            ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
