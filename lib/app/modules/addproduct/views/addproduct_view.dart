import 'package:buy_nest/app/common/customeButton.dart';
import 'package:buy_nest/app/common/customeTextfiled.dart';
import 'package:buy_nest/app/data/allcolors.dart';
import 'package:flutter/material.dart';

import 'package:get/get.dart';

import '../controllers/addproduct_controller.dart';

class AddproductView extends GetView<AddproductController> {
  const AddproductView({super.key});
  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    return Scaffold(
      backgroundColor: Allcolors.whiteColorS.withOpacity(0.8),
      appBar: AppBar(title: Text("Add Product")),
      body: Center(
        child: Container(
          height: 580,
          width: size.width - 40,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(25),
            color: Allcolors.whiteColorS,
          ),
          child: Center(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10.0),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Custometextfiled(
                    controller: controller.title,
                    hinetext: "Beleger",
                    prefixIcon: Icon(
                      Icons.production_quantity_limits,
                      color: Allcolors.blackcolor,
                    ),
                    labeltext: "Product Name",
                  ),
                  SizedBox(height: 10),
                  Custometextfiled(
                    controller: controller.description,
                    prefixIcon: Icon(
                      Icons.description_outlined,
                      color: Allcolors.blackcolor,
                    ),
                    labeltext: "Product Description",
                    hinetext: " this is a best product",
                  ),
                  SizedBox(height: 10),
                  Custometextfiled(
                    controller: controller.price,
                    prefixIcon: Icon(
                      Icons.price_change_outlined,
                      color: Allcolors.blackcolor,
                    ),
                    labeltext: "Price",
                    hinetext: "৳0000",
                  ),
                  SizedBox(height: 10),
                  Custometextfiled(
                    controller: controller.category,
                    prefixIcon: Icon(
                      Icons.category_outlined,
                      color: Allcolors.blackcolor,
                    ),
                    labeltext: "Product category",
                    hinetext: "Fabric",
                  ),
                  SizedBox(height: 10),
                  Row(
                    children: [
                      Expanded(
                        flex: 1,
                        child: InkWell(
                          onTap: () {
                            controller.addproductservice.pickImage();
                          },
                          child: Container(
                            height: 60,
                            width: 100,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.only(
                                bottomLeft: Radius.circular(10),
                                topLeft: Radius.circular(10),
                              ),
                              color: Allcolors.primaryColor,
                            ),
                            child: Center(child: Text("Image")),
                          ),
                        ),
                      ),
                      Expanded(
                        flex: 3,
                        child: Container(
                          height: 60,
                          width: size.width,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.only(
                              topRight: Radius.circular(10),
                              bottomRight: Radius.circular(10),
                            ),
                            color: Allcolors.secondaryColor,
                          ),
                          child: Padding(
                            padding: EdgeInsetsGeometry.symmetric(vertical: 18),
                            child:
                             controller.addproductservice.imagefile == null
                              ? Text("Image Path")
                              : Text(controller.addproductservice.imagefile!.path),
                        ),
                          ),
                        ),

                    ],
                  ),
                  SizedBox(height: 15),
                  Customebutton(
                    boxcolor: Allcolors.primaryColor,
                    text: "Upload Product",
                    onTap: () {
                      controller.addproduct();
                    },
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
