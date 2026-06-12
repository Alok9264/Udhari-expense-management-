import 'package:get/get.dart';
import 'package:udhari/features/amount/precentation/controller/amount_controller.dart';
import 'package:udhari/features/home/presentation/controller/home_controller.dart';

class AmountBinding extends Bindings{
  @override
  void dependencies() {
    Get.lazyPut(()=>AmountController());
    Get.lazyPut(()=>HomeController());
  }
}