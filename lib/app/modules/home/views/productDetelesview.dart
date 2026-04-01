import 'package:buy_nest/app/common/customeButton.dart';
import 'package:buy_nest/app/data/allcolors.dart';
import 'package:buy_nest/app/modules/home/Model/productModel.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';

class Productdetelesview extends StatefulWidget {
  const Productdetelesview({super.key});

  @override
  State<Productdetelesview> createState() => _ProductdetelesviewState();
}

class _ProductdetelesviewState extends State<Productdetelesview> {
  @override
  Widget build(BuildContext context) {
    final PorductModel? data = Get.arguments as PorductModel;
    if (data == null) {
      return Scaffold(body: Center(child: Text("No Data Found")));
    }
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Allcolors.redcolor,
        title: Text(data.title ?? "No Title"),
      ),
      body: Container(
        height: double.infinity,
        width: double.infinity,
        color: Allcolors.redcolor,
        child: Stack(
          alignment: AlignmentGeometry.bottomEnd,
          children: [
            Container(
              margin: EdgeInsetsDirectional.only(top: 120),
              height: 850,
              width: double.infinity - 50,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.only(
                  topRight: Radius.circular(90),
                  topLeft: Radius.circular(90),
                ),
                color: Allcolors.whiteColorS,
              ),
              child: Padding(
                padding: const EdgeInsets.only(left: 18.0, right: 18),
                child: SingleChildScrollView(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        margin: EdgeInsetsGeometry.only(top: 120),

                        child: Column(
                          children: [
                            Text(
                              data.title ?? "No Data",
                              style: GoogleFonts.inter(
                                fontSize: 18.0,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            SizedBox(height: 10),
                            Text(
                              data.description ?? "No Descirption",
                              style: TextStyle(
                                fontSize: 18,
                                color: Allcolors.blackcolor,
                              ),
                            ),
                            SizedBox(height: 25),
                            Row(
                              children: [
                                Icon(Icons.star),
                                Icon(Icons.star),
                                Icon(Icons.star),
                                Icon(Icons.star_border),
                                Text(
                                  "${data.rating!.rate}".toString(),
                                  style: TextStyle(
                                    fontSize: 20,
                                    color: Allcolors.blackcolor,
                                  ),
                                ),
                                Spacer(),
                                Text("\$${data.price}"),
                              ],
                            ),
                            SizedBox(height: 25),
                            Customebutton(
                              boxcolor: Allcolors.primaryColor,
                              text: "Add To Card",
                              onTap: () {},
                            ),
                            SizedBox(height: 200),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            Positioned(
              top: 1,
              left: 140,
              child: Align(
                alignment: AlignmentGeometry.topCenter,
                child: InkWell(
                  onTap: () {
                    if (data != null) {
                      showModalBottomSheet(
                        context: context,
                        builder: (_) {
                          return Container(
                            height: 550,
                            width: MediaQuery.of(context).size.width - 40,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(19),
                              gradient: LinearGradient(
                                colors: [
                                  Allcolors.primaryColor,
                                  Allcolors.secondaryColor,

                                  Allcolors.purplecolor,
                                  Allcolors.redcolor,
                                ],
                                begin: AlignmentGeometry.topCenter,
                                end: AlignmentGeometry.bottomCenter,
                              ),
                            ),
                            child: Image.network(data.image ?? "No data Found"),
                          );
                        },
                      );
                    }
                  },
                  child: CircleAvatar(
                    radius: 130.0,
                    backgroundColor: Allcolors.primaryColor,

                    backgroundImage: NetworkImage(data.image ?? ""),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
