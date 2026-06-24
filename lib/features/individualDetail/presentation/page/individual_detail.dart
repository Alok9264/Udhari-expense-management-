import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:udhari/core/routes/app_routes.dart';
import 'package:udhari/features/individualDetail/presentation/controller/individual_controller.dart';

class IndividualDetail extends GetWidget<IndividualController> {
  const IndividualDetail({super.key});

  @override
  Widget build(BuildContext context) {
    const primaryDarkGreen = Color(0xFF0F5132);
    const matteDark = Color(0xFF111A12);
    const scaffoldBg = Color(0xFFF5F8F6);

    return Scaffold(
      backgroundColor: scaffoldBg,
      appBar: AppBar(
        toolbarHeight: 70,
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
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              controller.item.fullName,
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
                fontSize: 18,
                letterSpacing: -0.3,
              ),
            ),
            SizedBox(height: 2),
            Text(
              "+91 ${controller.item.selectedPhoneNumber}",
              style: TextStyle(color: Color(0xB3FFFFFF), fontSize: 13),
            ),
          ],
        ),
        actions: [
          Container(
            margin: EdgeInsets.only(right: 8),
            child: IconButton(
              onPressed: () {
                controller.openDialer(controller.item.selectedPhoneNumber);
              },
              icon: Icon(Icons.call, color: Color(0xFF81C784)),
            ),
          ),
        ],
        bottom: PreferredSize(
          preferredSize: Size.fromHeight(Get.size.height * .11),
          child: Obx(() {
            double total = 0;
            for (var t in controller.transactionList) {
              t.isSend == 1 ? total += t.amount : total -= t.amount;
            }

            String statusText = total >= 0
                ? "YOU WILL GET BACK"
                : "YOU HAVE TO RETURN";
            Color balanceColor = total >= 0
                ? Color(0xFF2E7D32)
                : Colors.red.shade800;
            Color avatarBg = total >= 0 ? Color(0xFFE8F5E9) : Color(0xFFFFEBEE);

            return Container(
              padding: EdgeInsets.symmetric(vertical: 14, horizontal: 16),
              margin: EdgeInsets.only(left: 16, right: 16, bottom: 16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                boxShadow: [
                  BoxShadow(
                    color: Color(0x0D000000),
                    // Precise 5% raw hex opacity shadow layer
                    blurRadius: 12,
                    offset: Offset(0, 4),
                  ),
                ],
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        statusText,
                        style: TextStyle(
                          color: Color(0xFF757575),
                          fontSize: 11,
                          fontWeight: FontWeight.bold,
                          letterSpacing: 0.5,
                        ),
                      ),
                      SizedBox(height: 4),
                      Text(
                        "₹${total.abs().toStringAsFixed(2)}",
                        style: TextStyle(
                          color: balanceColor,
                          fontWeight: FontWeight.w900,
                          fontSize: 22,
                        ),
                      ),
                    ],
                  ),
                  CircleAvatar(
                    backgroundColor: avatarBg,
                    radius: 20,
                    child: Icon(
                      total >= 0 ? Icons.arrow_upward : Icons.arrow_downward,
                      color: balanceColor,
                      size: 20,
                    ),
                  ),
                ],
              ),
            );
          }),
        ),
      ),
      body: Obx(() {
        if (controller.transactionList.isEmpty) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  Icons.receipt_long_outlined,
                  size: 60,
                  color: Color(0xFFE0E0E0),
                ),
                SizedBox(height: 12),
                Text(
                  "No transactions yet",
                  style: TextStyle(
                    color: Colors.grey,
                    fontSize: 15,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          );
        }

        return ListView.builder(
          padding: EdgeInsets.symmetric(vertical: 12),
          itemCount: controller.transactionList.length,
          itemBuilder: (context, index) {
            final transaction = controller.transactionList[index];

            return GestureDetector(
              onLongPress: () {
                Get.defaultDialog(
                  title: "Delete Transaction?",
                  titleStyle: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: matteDark,
                  ),
                  middleText:
                      "Are you sure you want to remove this entry of ₹${transaction.amount} permanently?",
                  textConfirm: "Delete",
                  textCancel: "Cancel",
                  confirmTextColor: Colors.white,
                  buttonColor: Colors.red.shade800,
                  cancelTextColor: matteDark,
                  onConfirm: () {
                    if (transaction.id != null) {
                      controller.deleteTransaction(transaction.id!);
                      Get.back();
                    }
                  },
                );
              },
              child: transaction.isSend == 1
                  ? _buildSendItem(
                      sAmount: "${transaction.amount}",
                      sMessage: transaction.remarks,
                      sDate:
                          "${transaction.dateTime.day}/${transaction.dateTime.month}/${transaction.dateTime.year}",
                      sTime:
                          "${transaction.dateTime.hour.toString().padLeft(2, '0')}:${transaction.dateTime.minute.toString().padLeft(2, '0')}",
                    )
                  : _buildReceiveItem(
                      rAmount: "${transaction.amount}",
                      rMessage: transaction.remarks,
                      rDate:
                          "${transaction.dateTime.day}/${transaction.dateTime.month}/${transaction.dateTime.year}",
                      rTime:
                          "${transaction.dateTime.hour.toString().padLeft(2, '0')}:${transaction.dateTime.minute.toString().padLeft(2, '0')}",
                    ),
            );
          },
        );
      }),

      floatingActionButton: FloatingActionButton.extended(
        backgroundColor: primaryDarkGreen,
        foregroundColor: Colors.white,
        elevation: 4,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        onPressed: () {
          Get.toNamed(AppRoutes.amountPage, arguments: Get.arguments);
        },
        icon: Icon(CupertinoIcons.add, size: 20, fontWeight: FontWeight.bold),
        label: Text(
          "NEW TRANSACTION",
          style: TextStyle(fontWeight: FontWeight.bold, letterSpacing: 0.5),
        ),
      ),
    );
  }

  Widget _buildSendItem({
    required String sAmount,
    required String sMessage,
    required String sDate,
    required String sTime,
  }) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 16, vertical: 6),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          SizedBox(width: Get.size.width * .25),
          Flexible(
            child: Container(
              padding: EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Color(0xFFFFEBEE), // Replaced red.shade50
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(16),
                  bottomLeft: Radius.circular(16),
                  topRight: Radius.circular(16),
                ),
                border: Border.all(
                  color: Color(0xFFFFCDD2),
                ), // Replaced red.shade100
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        "- ₹$sAmount",
                        style: TextStyle(
                          color: Colors.red.shade800,
                          fontSize: 17,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      SizedBox(width: 4),
                      Icon(
                        Icons.arrow_upward,
                        size: 14,
                        color: Colors.red.shade800,
                      ),
                    ],
                  ),
                  if (sMessage.isNotEmpty)
                    Padding(
                      padding: EdgeInsets.symmetric(vertical: 4),
                      child: Text(
                        sMessage,
                        style: TextStyle(color: Color(0xFF212121)),
                      ),
                    ),
                  Divider(height: 12, thickness: 0.5, color: Color(0x33000000)),
                  Text(
                    "$sDate • $sTime",
                    style: TextStyle(color: Color(0xFF757575), fontSize: 11),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildReceiveItem({
    required String rAmount,
    required String rMessage,
    required String rDate,
    required String rTime,
  }) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 16, vertical: 6),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          Flexible(
            child: Container(
              padding: EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Color(0xFFE8F5E9), // Replaced green.shade50
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(16),
                  bottomRight: Radius.circular(16),
                  topRight: Radius.circular(16),
                ),
                border: Border.all(
                  color: Color(0xFFC8E6C9),
                ), // Replaced green.shade100
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        Icons.arrow_downward,
                        size: 14,
                        color: Color(0xFF2E7D32),
                      ),
                      SizedBox(width: 4),
                      Text(
                        "+ ₹$rAmount",
                        style: TextStyle(
                          color: Color(0xFF2E7D32),
                          fontSize: 17,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                  if (rMessage.isNotEmpty)
                    Padding(
                      padding: EdgeInsets.symmetric(vertical: 4),
                      child: Text(
                        rMessage,
                        style: TextStyle(color: Color(0xFF212121)),
                      ),
                    ),
                  Divider(height: 12, thickness: 0.5, color: Color(0x33000000)),
                  Text(
                    "$rDate • $rTime",
                    style: TextStyle(color: Color(0xFF757575), fontSize: 11),
                  ),
                ],
              ),
            ),
          ),
          SizedBox(width: Get.size.width * .25),
        ],
      ),
    );
  }
}
