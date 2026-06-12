import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:udhari/features/googleSignIn/google_sign_in_controller.dart';

import '../../core/routes/app_routes.dart';

class GoogleSignIn extends GetWidget<GoogleSignInController> {
  const GoogleSignIn({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ElevatedButton(
              onPressed: () async {
                await controller.googleLogin();
                Get.offNamed(AppRoutes.home);
              },
              // Get.offNamed(AppRoutes.home);
              child: Text("Google"),
            ),
          ],
        ),
      ),
    );
  }
}
