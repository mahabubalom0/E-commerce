import 'package:buy_nest/app/data/allcolors.dart';
import 'package:buy_nest/app/routes/app_pages.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import '../controllers/home_controller.dart';

class HomeView extends GetView<HomeController> {
  HomeView({Key? key}) : super(key: key) {
    // controller inject
    if (!Get.isRegistered<HomeController>()) {
      Get.put(HomeController());
    }
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Product Page",
          style: GoogleFonts.allison(fontSize: 21, color: Colors.black),
        ),
        backgroundColor: Colors.black12,
        elevation: 0,
        centerTitle: true,
        actions: [
          InkWell(
            onTap: () {
              Get.toNamed(Routes.ADDPRODUCT);
            },
            child: Icon(Icons.add, size: 35, color: Colors.white),
          ),
          SizedBox(width: 10),
          GestureDetector(
            onTap: () {
              Get.toNamed(Routes.SETTINGS);
            },
            child: Icon(
              Icons.settings_suggest_sharp,
              size: 35,
              color: Allcolors.whiteColorS,
            ),
          ),
          SizedBox(width: 10),
        ],
      ),
      body: Column(
        children: [
          Expanded(
            child: Obx(() {
              return controller.productList.isEmpty
                  ? Center(child: CircularProgressIndicator())
                  : GridView.builder(
                      itemCount: controller.productList.length,
                      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 2,
                      ),
                      itemBuilder: (context, index) {
                        final product = controller.productList[index];

                        return InkWell(
                          onTap: () {
                            Get.toNamed(
                              Routes.PRODUCTDETELS,
                              arguments: product,
                            );
                          },
                          child: Card(
                            child: Column(
                              children: [
                                Container(
                                  height: 110,
                                  width: 110,
                                  child: Image.network(
                                    product.image.toString(),
                                  ),
                                ),
                                Text(
                                  product.title ?? "No title".toString(),
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                ),
                                Text(product.price.toString()),
                              ],
                            ),
                          ),
                        );
                      },
                    );
            }),
          ),
        ],
      ),
    );
  }
}
