import 'package:get/get.dart';
import 'package:udhari/features/privacyPolicy/presentation/controller/privacy_policy_controller.dart';

class PrivacyPolicyBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => PrivacyPolicyController());
  }
}
