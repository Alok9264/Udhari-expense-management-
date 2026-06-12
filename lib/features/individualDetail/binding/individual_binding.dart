import 'package:get/get.dart';
import 'package:udhari/features/home/presentation/controller/home_controller.dart';
import 'package:udhari/features/individualDetail/presentation/controller/individual_controller.dart';

class IndividualBinding extends Bindings{
  @override
  void dependencies() {
    Get.lazyPut(()=>IndividualController());
    Get.lazyPut(()=>HomeController());
  }
}
