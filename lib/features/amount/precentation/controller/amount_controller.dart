import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:udhari/features/data/data_model.dart';
import '../../../individualDetail/presentation/controller/individual_controller.dart';

class AmountController extends GetxController {
  final IndividualController individualController =
      Get.find<IndividualController>();

  late ContactDataModel item;

  @override
  void onInit() {
    item = Get.arguments;
    updateDate();
    super.onInit();
  }

  // Date & Time..........................................................
  var displayDate = "".obs;
  var displayTime = "".obs;

  void updateDate() {
    DateTime now = DateTime.now();
    displayDate.value = DateFormat('d MMM y').format(now);
    displayTime.value = DateFormat('hh:mm a').format(now);
  }

  //Controllers............................................................
  final amountController = TextEditingController();
  final notesController = TextEditingController();

  // Clear controllers after saving........................................
  void clearControllers() {
    amountController.clear();
    notesController.clear();
  }

  //Radio Group............................................................
  var selectedRadio = 1.obs;
  var selectedColor = Colors.red.obs;

  void updateRadio(int? value) {
    if (value != null) {
      selectedRadio.value = value;
      selectedColor.value = Colors.red;
    }
  }
}
