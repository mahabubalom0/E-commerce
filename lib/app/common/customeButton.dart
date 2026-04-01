import 'package:flutter/material.dart';
import 'package:get/get.dart';

class Customebutton extends StatelessWidget {
  final Color boxcolor;
  final String text;
  final Color? textcolor;
  final VoidCallback onTap;
  const Customebutton({
    super.key,
    required this.boxcolor,
    required this.text,
    this.textcolor,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        height: 45,
        width: Get.width,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(25),
          color: boxcolor,
        ),
        child: Center(
          child: Text(
            text,
            style: TextStyle(
              fontSize: 17,
              color: textcolor,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ),
    );
  }
}
