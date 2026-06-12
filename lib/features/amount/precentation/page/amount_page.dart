import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:udhari/features/amount/precentation/controller/amount_controller.dart';
import 'package:udhari/features/data/data_model.dart';

class AmountPage extends GetWidget<AmountController> {
  const AmountPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.black,
        leading: IconButton(
          onPressed: () => Get.back(),
          icon: Icon(Icons.close, color: Colors.white),
        ),
        title: Text(
          "Entry for ${controller.item.fullName}",
          style: TextStyle(color: Colors.white, fontSize: 18),
        ),
      ),

      body: SingleChildScrollView(
        padding: EdgeInsets.all(20),
        child: Column(
          children: [
            Obx(
              () => Row(
                children: [
                  _radioButton("You Gave", 1, Colors.redAccent),
                  SizedBox(width: 15),
                  _radioButton("You Got", 2, Colors.greenAccent),
                ],
              ),
            ),

            SizedBox(height: 30),

            TextField(
              controller: controller.amountController,
              keyboardType: TextInputType.number,
              style: TextStyle(
                color: Colors.white,
                fontSize: 32,
                fontWeight: FontWeight.bold,
              ),
              textAlign: TextAlign.center,
              decoration: InputDecoration(
                prefixText: "₹ ",
                prefixStyle: TextStyle(color: Colors.white54, fontSize: 24),
                hintText: "0.00",
                hintStyle: TextStyle(color: Colors.white24),
                enabledBorder: UnderlineInputBorder(
                  borderSide: BorderSide(color: Colors.white24),
                ),
                focusedBorder: UnderlineInputBorder(
                  borderSide: BorderSide(color: Colors.white),
                ),
              ),
            ),

            SizedBox(height: 30),

            TextField(
              controller: controller.notesController,
              maxLines: 2,
              style: TextStyle(color: Colors.white),
              decoration: InputDecoration(
                labelText: "Add Remarks",
                labelStyle: TextStyle(color: Colors.white54),
                filled: true,
                fillColor: Color(0xFF1A1A1A),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),

            SizedBox(height: 25),

            Container(
              padding: EdgeInsets.all(15),
              decoration: BoxDecoration(
                color: Color(0xFF1A1A1A),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  _dateTimeInfo(
                    Icons.calendar_today,
                    controller.displayDate.value,
                  ),
                  Container(width: 1, height: 20, color: Colors.white12),
                  _dateTimeInfo(
                    Icons.access_time,
                    controller.displayTime.value,
                  ),
                ],
              ),
            ),

            SizedBox(height: 40),

            ElevatedButton(
              style: ElevatedButton.styleFrom(
                minimumSize: Size(Get.size.width * .9, 50),
                backgroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              onPressed: () async {
                Get.back();
                if (controller.amountController.text.isNotEmpty) {
                  await controller.individualController.saveTransactionDetails(
                    TransactionModel(
                      userId: controller.item.id ?? 0,
                      isSend: controller.selectedRadio.value,
                      amount:
                          double.tryParse(controller.amountController.text) ??
                          0.0,
                      remarks: controller.notesController.text,
                      dateTime: DateTime.now(),
                    ),
                  );
                  controller.clearControllers();
                } else {
                  Get.snackbar(
                    "Missing Info",
                    "Please enter an amount",
                    snackPosition: SnackPosition.BOTTOM,
                    backgroundColor: Colors.white,
                    colorText: Colors.black,
                  );
                }
              },
              child: Text(
                "SAVE TRANSACTION",
                style: TextStyle(
                  color: Colors.black,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 1,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _radioButton(String label, int value, Color color) {
    bool isSelected = controller.selectedRadio.value == value;
    return Expanded(
      child: GestureDetector(
        onTap: () => controller.updateRadio(value),
        child: AnimatedContainer(
          duration: Duration(milliseconds: 200),
          padding: EdgeInsets.symmetric(vertical: 12),
          decoration: BoxDecoration(
            color: isSelected ? color.withOpacity(0.1) : Colors.transparent,
            borderRadius: BorderRadius.circular(10),
            border: Border.all(color: isSelected ? color : Colors.white10),
          ),
          child: Center(
            child: Text(
              label,
              style: TextStyle(
                color: isSelected ? color : Colors.white54,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _dateTimeInfo(IconData icon, String text) {
    return Row(
      children: [
        Icon(icon, color: Colors.white54, size: 16),
        SizedBox(width: 8),
        Text(text, style: TextStyle(color: Colors.white70)),
      ],
    );
  }
}
