import 'package:get/get.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:udhari/core/routes/app_routes.dart';

class SplashController extends GetxController {
  @override
  void onInit() {
    _navigate();
    super.onInit();
  }

  Future<void> _navigate() async {
    Future.delayed(Duration(seconds: 5), () {
      Get.offNamed(AppRoutes.home);
    });
  }
}
