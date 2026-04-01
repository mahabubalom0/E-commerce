import 'package:get/get.dart';

import '../modules/addproduct/bindings/addproduct_binding.dart';
import '../modules/addproduct/views/addproduct_view.dart';
import '../modules/home/bindings/home_binding.dart';
import '../modules/home/views/home_view.dart';
import '../modules/home/views/productDetelesview.dart';
import '../modules/w_ui/auth/login/bindings/loin_binding.dart';
import '../modules/w_ui/auth/login/views/loin_view.dart';
import '../modules/w_ui/auth/singup/bindings/singup_binding.dart';
import '../modules/w_ui/auth/singup/views/singup_view.dart';
import '../modules/w_ui/otherPage/buttomnavbar/bindings/buttomnavbar_binding.dart';
import '../modules/w_ui/otherPage/buttomnavbar/views/buttomnavbar_view.dart';
import '../modules/w_ui/otherPage/splash/bindings/splash_binding.dart';
import '../modules/w_ui/otherPage/splash/views/splash_view.dart';
import '../modules/w_ui/settings/settings/bindings/settings_binding.dart';
import '../modules/w_ui/settings/settings/views/settings_view.dart';
import '../modules/w_ui/settings/updateprofile/bindings/updateprofile_binding.dart';
import '../modules/w_ui/settings/updateprofile/views/updateprofile_view.dart';

part 'app_routes.dart';

class AppPages {
  AppPages._();

  static const INITIAL = Routes.BUTTOMNAVBAR;

  static final routes = [
    GetPage(
      name: _Paths.LOGIN,
      page: () => const LoinView(),
      binding: LoinBinding(),
    ),
    GetPage(
      name: _Paths.SPLASH,
      page: () => const SplashView(),
      binding: SplashBinding(),
    ),
    GetPage(
      name: _Paths.HOME,
      page: () =>  HomeView(),
      binding: HomeBinding(),
    ),
    GetPage(
      name: _Paths.ADDPRODUCT,
      page: () => const AddproductView(),
      binding: AddproductBinding(),
    ),
    GetPage(name: _Paths.PRODUCTDETELS, page: () => const Productdetelesview()),
    GetPage(
      name: _Paths.SINGUP,
      page: () => const SingupView(),
      binding: SingupBinding(),
    ),
    GetPage(
      name: _Paths.SETTINGS,
      page: () => const SettingsView(),
      binding: SettingsBinding(),
      children: [
        GetPage(
          name: _Paths.UPDATEPROFILE,
          page: () => const UpdateprofileView(),
          binding: UpdateprofileBinding(),
        ),
      ],
    ),
    GetPage(
      name: _Paths.BUTTOMNAVBAR,
      page: () => const ButtomnavbarView(),
      binding: ButtomnavbarBinding(),
    ),
  ];
}
