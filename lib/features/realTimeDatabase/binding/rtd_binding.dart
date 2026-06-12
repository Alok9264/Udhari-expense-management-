import 'package:get/get.dart';
import 'package:udhari/features/realTimeDatabase/presentation/controller/rtd_controller.dart';

class RtdBinding extends Bindings{
  @override
  void dependencies() {
    Get.lazyPut(()=>RtdController());
  }
}