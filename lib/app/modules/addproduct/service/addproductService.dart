import 'dart:io';
import 'package:buy_nest/app/data/app_component.dart';
import 'package:http/http.dart' as http;
import 'package:image_picker/image_picker.dart';
import 'package:get/get.dart';

class Addproductservice {
  String url = "${AppComponent.baseurl}${AppComponent.addproducturl}";

  File? imagefile;

  // image picker
  pickImage() async {
    final imagepicker = ImagePicker();
    final picker = await imagepicker.pickImage(source: ImageSource.gallery);

    if (picker != null) {
      imagefile = File(picker.path);
    }
  }

  // api call
  getaddProduct(
    String title,
    String description,
    String price,
    String category,
  ) async {
    var uri = Uri.parse(url);

    var request = http.MultipartRequest("POST", uri);

    request.fields["titles"] = title;
    request.fields["prices"] = price;
    request.fields["descriptions"] = description;
    request.fields["categorys"] = category;

    // image add
    if (imagefile != null) {
      request.files.add(
        await http.MultipartFile.fromPath(
          "image", // api field name
          imagefile!.path,
        ),
      );
    }

    var response = await request.send();
    print(response.statusCode);
    if (response.statusCode == 201) {
      print("Product Added Successfully");
    } else {
      print("Failed");
    }
  }
}
