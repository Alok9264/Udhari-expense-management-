import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:udhari/features/amount/precentation/controller/amount_controller.dart';
import 'package:udhari/features/data/data_model.dart';

class AmountPage extends GetWidget<AmountController> {
  const AmountPage({super.key});

  @override
  Widget build(BuildContext context) {
    const primaryDarkGreen = Color(0xFF0F5132);
    const matteDark = Color(0xFF111A12);
    const scaffoldBg = Color(0xFFF5F8F6);

    return Scaffold(
      backgroundColor: scaffoldBg,
      appBar: AppBar(
        backgroundColor: primaryDarkGreen,
        elevation: 0,
        leading: IconButton(
          onPressed: () => Get.back(),
          icon: Icon(Icons.close, color: Colors.white),
        ),
        title: Text(
          "Entry for ${controller.item.fullName}",
          style: TextStyle(
            color: Colors.white,
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // 1. Transaction Type Toggle Selector (Replaced withOpacity completely)
            Obx(
              () => Row(
                children: [
                  _radioButton(
                    "You Gave (Out)",
                    1,
                    Color(0xFFC62828),
                    Color(0xFFFFEBEE),
                  ),
                  SizedBox(width: 16),
                  _radioButton(
                    "You Got (In)",
                    2,
                    Color(0xFF2E7D32),
                    Color(0xFFE8F5E9),
                  ),
                ],
              ),
            ),
            SizedBox(height: 36),

            // 2. High-Emphasis Amount Input Field
            Center(
              child: TextField(
                controller: controller.amountController,
                keyboardType: TextInputType.numberWithOptions(decimal: true),
                style: TextStyle(
                  color: matteDark,
                  fontSize: 40,
                  fontWeight: FontWeight.w900,
                ),
                textAlign: TextAlign.center,
                decoration: InputDecoration(
                  prefixText: "₹ ",
                  prefixStyle: TextStyle(
                    color: primaryDarkGreen,
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                  ),
                  hintText: "0",
                  hintStyle: TextStyle(color: Color(0xFFBDBDBD)),
                  enabledBorder: UnderlineInputBorder(
                    borderSide: BorderSide(
                      color: Color(0xFFE0E0E0),
                      width: 2,
                    ),
                  ),
                  focusedBorder: UnderlineInputBorder(
                    borderSide: BorderSide(
                      color: primaryDarkGreen,
                      width: 2.5,
                    ),
                  ),
                ),
              ),
            ),
            SizedBox(height: 36),

            // 3. Narrative Remarks Section
            TextField(
              controller: controller.notesController,
              maxLines: 2,
              style: TextStyle(color: matteDark),
              decoration: InputDecoration(
                labelText: "Add Remarks / Notes",
                labelStyle: TextStyle(color: Color(0xFF757575)),
                filled: true,
                fillColor: Colors.white,
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(14),
                  borderSide: BorderSide(color: Color(0xFFE0E0E0)),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(14),
                  borderSide: BorderSide(color: primaryDarkGreen, width: 1.5),
                ),
              ),
            ),
            SizedBox(height: 20),

            // 4. Live Logged Timestamp Information Display Block
            Container(
              padding: EdgeInsets.symmetric(vertical: 16, horizontal: 12),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: Color(0xFFE0E0E0)),
              ),
              child: Obx(
                () => Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    _dateTimeInfo(
                      Icons.calendar_today_rounded,
                      controller.displayDate.value,
                    ),
                    Container(width: 1, height: 20, color: Color(0xFFE0E0E0)),
                    _dateTimeInfo(
                      Icons.access_time_rounded,
                      controller.displayTime.value,
                    ),
                  ],
                ),
              ),
            ),
            SizedBox(height: 40),

            // 5. Finalize Verification Form Engine Button
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                minimumSize: Size(Get.size.width, 54),
                backgroundColor: primaryDarkGreen,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
                elevation: 0,
              ),
              onPressed: () async {
                final amountText = controller.amountController.text.trim();
                if (amountText.isNotEmpty) {
                  Get.back();
                  await controller.individualController.saveTransactionDetails(
                    TransactionModel(
                      userId: controller.item.id ?? 0,
                      isSend: controller.selectedRadio.value,
                      amount: double.tryParse(amountText) ?? 0.0,
                      remarks: controller.notesController.text.trim(),
                      dateTime: DateTime.now(),
                    ),
                  );
                  controller.clearControllers();
                } else {
                  Get.snackbar(
                    "Amount Required",
                    "Please enter a valid numeric value to save this ledger entry.",
                    snackPosition: SnackPosition.BOTTOM,
                    backgroundColor: Colors.red.shade800,
                    colorText: Colors.white,
                    margin: EdgeInsets.all(16),
                  );
                }
              },
              child: Text(
                "SAVE TRANSACTION ENTRY",
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 0.5,
                  fontSize: 15,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _radioButton(
    String label,
    int value,
    Color activeColor,
    Color activeBg,
  ) {
    bool isSelected = controller.selectedRadio.value == value;
    return Expanded(
      child: GestureDetector(
        onTap: () => controller.updateRadio(value),
        child: AnimatedContainer(
          duration: Duration(milliseconds: 180),
          padding: EdgeInsets.symmetric(vertical: 14),
          decoration: BoxDecoration(
            color: isSelected ? activeBg : Colors.white,
            borderRadius: BorderRadius.circular(14),
            border: Border.all(
              color: isSelected ? activeColor : Color(0xFFE0E0E0),
              width: isSelected ? 1.5 : 1.0,
            ),
          ),
          child: Center(
            child: Text(
              label,
              style: TextStyle(
                color: isSelected ? activeColor : Color(0xFF616161),
                fontWeight: FontWeight.bold,
                fontSize: 14,
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _dateTimeInfo(IconData icon, String text) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, color: Color(0xFF0F5132), size: 18),
        SizedBox(width: 8),
        Text(
          text,
          style: TextStyle(
            color: Color(0xFF424242),
            fontWeight: FontWeight.w600,
            fontSize: 14,
          ),
        ),
      ],
    );
  }
}
