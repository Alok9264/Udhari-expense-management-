import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:udhari/features/privacyPolicy/presentation/controller/privacy_policy_controller.dart';
import 'package:webview_flutter/webview_flutter.dart';

class PrivacyPolicy extends GetWidget<PrivacyPolicyController> {
  const PrivacyPolicy({super.key});

  @override
  Widget build(BuildContext context) {
    const primaryDarkGreen = Color(0xFF0F5132);
    const accentGreen = Color(0xFF81C784);
    const matteDark = Color(0xFF111A12);
    const scaffoldBg = Color(0xFFF5F8F6);

    return Scaffold(
      appBar: AppBar(
        backgroundColor: primaryDarkGreen,
        automaticallyImplyLeading: false,
        elevation: 0,
        leading: Container(
          margin: EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: Color(0x33FFFFFF),
            borderRadius: BorderRadius.circular(12),
          ),
          child: IconButton(
            onPressed: () => Get.back(),
            icon: Icon(Icons.arrow_back_ios_new, color: Colors.white, size: 18),
          ),
        ),
        title: Text(
          "Privacy Policy",
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
            fontSize: 18,
            letterSpacing: -0.3,
          ),
        ),
      ),
      body: Stack(
        children: [
          WebViewWidget(controller: controller.webViewController),

          Obx(
            () => controller.isLoading.value
                ? const Center(child: CircularProgressIndicator())
                : const SizedBox(),
          ),
        ],
      ),
    );
  }
}
