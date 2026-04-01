import 'package:buy_nest/app/common/customeButton.dart';
import 'package:buy_nest/app/common/customeTextfiled.dart';
import 'package:buy_nest/app/data/allcolors.dart';
import 'package:buy_nest/app/routes/app_pages.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';

import 'package:get/get.dart';

import '../controllers/loin_controller.dart';

class LoinView extends GetView<LoinController> {
  const LoinView({super.key});
  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;

    return Scaffold(
      body: SingleChildScrollView(
        child: Container(
          height: size.height,
          width: size.width,
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [
                Allcolors.primaryColor,
                Allcolors.secondaryColor,
                Allcolors.redcolor,
                Allcolors.primaryColor,
                Allcolors.blackcolor,
              ],
              begin: AlignmentGeometry.topCenter,
              end: AlignmentGeometry.bottomCenter,
            ),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,

            children: [
              Padding(
                padding: const EdgeInsets.only(left: 22.0),
                child: Align(
                  alignment: AlignmentGeometry.centerLeft,
                  child: Text.rich(
                    TextSpan(
                      children: [
                        TextSpan(
                          text: "Login to \n",
                          style: TextStyle(
                            fontSize: 25,
                            color: Allcolors.blackcolor,
                          ),
                        ),
                        TextSpan(
                          text: "Your Account",
                          style: TextStyle(fontSize: 20),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              Container(
                height: size.height - 600,
                width: size.width - 20,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(25),
                  color: Allcolors.purplecolor.withOpacity(0.4),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Custometextfiled(
                        controller: controller.usernameclt,
                        hinetext: "Mahabub Alam",

                        prefixIcon: Icon(
                          Icons.person,
                          color: Allcolors.whiteColorS,
                          size: 35,
                        ),
                      ),
                      SizedBox(height: 15),
                      Custometextfiled(
                        controller: controller.emailclt,
                        hinetext: "admin@gmail.com",
                        prefixIcon: Icon(
                          Icons.email,
                          size: 28,
                          color: Allcolors.whiteColorS,
                        ),
                      ),
                      SizedBox(height: 15),
                      Obx(
                        () => Custometextfiled(
                          controller: controller.passwordclt,
                          obscureText: controller.ispassword.value,
                          prefixIcon: Icon(
                            Icons.password,
                            size: 30,
                            color: Allcolors.whiteColorS,
                          ),
                          hinetext: "xxxxxxxxxx",
                          suffixIcon: GestureDetector(
                            onTap: () {
                              controller.togglePassword();
                            },
                            child: controller.ispassword.value
                                ? Icon(
                                    Icons.visibility,
                                    size: 30,
                                    color: Allcolors.whiteColorS,
                                  )
                                : Icon(
                                    Icons.visibility_off,
                                    size: 30,
                                    color: Allcolors.whiteColorS,
                                  ),
                          ),
                        ),
                      ),

                      SizedBox(height: 40),
                      Obx(
                        () => controller.isloding.value
                            ? Center(child: CircularProgressIndicator())
                            : Customebutton(
                                boxcolor: Allcolors.primaryColor,
                                text: "Login",
                                onTap: () {
                                  if (controller.usernameclt.text.isNotEmpty &
                                      controller.emailclt.text.isNotEmpty &
                                      controller.passwordclt.text.isNotEmpty) {
                                    controller.getlogin();
                                    Get.toNamed(Routes.HOME);
                                    ScaffoldMessenger.of(context).showSnackBar(
                                      SnackBar(
                                        content: Text(
                                          "Your Login Successfully!",
                                        ),
                                      ),
                                    );
                                  } else {
                                    showModalBottomSheet(
                                      context: context,
                                      builder: (_) {
                                        return DisableWidgetInspectorScope(
                                          child: Container(
                                            height: 500,
                                            width: 500,
                                            color: Allcolors.redcolor,
                                            child: Center(
                                              child: Text(
                                                "please fill up your frome!",
                                                style: TextStyle(
                                                  fontSize: 25,
                                                  color: Allcolors.whiteColorS,
                                                ),
                                              ),
                                            ),
                                          ),
                                        );
                                      },
                                    );
                                  }
                                },
                              ),
                      ),
                      SizedBox(height: 10),
                      Text.rich(
                        TextSpan(
                          children: [
                            TextSpan(
                              text: "No account yet? ",
                              style: TextStyle(color: Allcolors.whiteColorS),
                            ),
                            TextSpan(
                              text: "Sign up",
                              style: TextStyle(
                                fontSize: 21,
                                color: Allcolors.redcolor,
                              ),
                              recognizer: TapGestureRecognizer()
                                ..onTap = () {
                                  Get.toNamed(Routes.SINGUP);
                                },
                            ),
                            TextSpan(
                              text: " here",
                              style: TextStyle(color: Allcolors.whiteColorS),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
