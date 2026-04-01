import 'package:buy_nest/app/data/allcolors.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class Custometextfiled extends StatelessWidget {
  final TextEditingController? controller;
  final String? hinetext;
  final String? labeltext;
  final Icon? prefixIcon;
  final Widget? suffixIcon;
  final bool? obscureText;
  final String? prefixedtext;
  final String? Function(String?)? validator;
  const Custometextfiled({
    super.key,
    this.controller,
    this.hinetext,
    this.labeltext,
    this.suffixIcon,
    this.prefixIcon,
    this.obscureText,
    this.prefixedtext,
    this.validator,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: Get.width,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(25),
        color: Allcolors.blackcolor.withOpacity(0.5),
      ),
      child: TextFormField(
        controller: controller,
        validator: validator,
        style: TextStyle(fontSize: 19, color: Allcolors.whiteColorS),
        minLines: 1,
        obscureText: obscureText == false,
        decoration: InputDecoration(
          hintText: hinetext,
          hintStyle: TextStyle(
            fontSize: 18,
            color: Allcolors.whiteColorS.withOpacity(0.6),
          ),
          labelText: labeltext,
          labelStyle: TextStyle(
            fontSize: 16,
            color: Allcolors.whiteColorS.withOpacity(0.6),
            fontWeight: FontWeight.bold,
          ),
          suffixIcon: suffixIcon,
          prefixIcon: prefixIcon,
          prefixText: prefixedtext,
          border: InputBorder.none,

          contentPadding: EdgeInsetsGeometry.symmetric(
            vertical: 14,
            horizontal: 12,
          ),
        ),
      ),
    );
  }
}
