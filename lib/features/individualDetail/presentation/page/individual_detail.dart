import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:udhari/core/routes/app_routes.dart';
import 'package:udhari/features/individualDetail/presentation/controller/individual_controller.dart';

class IndividualDetail extends GetWidget<IndividualController> {
  const IndividualDetail({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.purple.shade100,
        automaticallyImplyLeading: false,
        leading: Container(
          margin: EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(0.5),
            borderRadius: BorderRadius.circular(10),
          ),
          child: IconButton(
            onPressed: () => Get.back(),
            icon: Icon(Icons.arrow_back_ios_new, color: Colors.black, size: 20),
          ),
        ),
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              controller.item.fullName,
              style: TextStyle(
                color: Colors.black,
                fontWeight: FontWeight.bold,
                fontSize: 18,
              ),
            ),
            Text(
              "+91 ${controller.item.selectedPhoneNumber}",
              style: TextStyle(color: Colors.black54, fontSize: 13),
            ),
          ],
        ),
        actions: [
          IconButton(
            onPressed: () {
              controller.openDialer(controller.item.selectedPhoneNumber);
            },
            icon: Icon(Icons.call, color: Colors.green),
          ),
        ],
        bottom: PreferredSize(
          preferredSize: Size.fromHeight(Get.size.height * .12),
          child: Obx(() {
            double total = 0;
            for (var t in controller.transactionList) {
              // Ensure consistency with the home screen logic
              t.isSend == 1 ? total += t.amount : total -= t.amount;
            }

            // Fix: Logic alignment
            String statusText = total >= 0
                ? "YOU WILL GET BACK"
                : "YOU HAVE TO RETURN";
            Color balanceColor = total >= 0
                ? Colors.green.shade700
                : Colors.redAccent;

            return Container(
              padding: EdgeInsets.symmetric(vertical: 12, horizontal: 16),
              margin: EdgeInsets.only(left: 16, right: 16, bottom: 16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.05),
                    blurRadius: 10,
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
                          color: Colors.black45,
                          fontSize: 11,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        "₹ ${total.abs().toStringAsFixed(2)}",
                        style: TextStyle(
                          color: balanceColor,
                          fontWeight: FontWeight.w900,
                          fontSize: 22,
                        ),
                      ),
                    ],
                  ),
                  CircleAvatar(
                    backgroundColor: balanceColor.withOpacity(0.1),
                    radius: 18,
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

      // Inside your IndividualDetail build method
      body: Obx(() {
        if (controller.transactionList.isEmpty) {
          return Center(
            child: Text(
              "No transactions yet",
              style: TextStyle(color: Colors.grey),
            ),
          );
        }

        return ListView.builder(
          itemCount: controller.transactionList.length,
          itemBuilder: (context, index) {
            final transaction = controller.transactionList[index];

            // LONG PRESSES to delete.........................
            return GestureDetector(
              onLongPress: () {
                Get.defaultDialog(
                  title: "Delete Transaction?",
                  middleText:
                      "Are you sure you want to remove this entry of ₹${transaction.amount} permanently?",
                  textConfirm: "Delete",
                  textCancel: "Cancel",
                  confirmTextColor: Colors.white,
                  buttonColor: Colors.redAccent,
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
                          "${transaction.dateTime.day}/${transaction.dateTime.month}",
                      sTime:
                          "${transaction.dateTime.hour.toString().padLeft(2, '0')}:${transaction.dateTime.minute.toString().padLeft(2, '0')}",
                    )
                  : _buildReceiveItem(
                      rAmount: "${transaction.amount}",
                      rMessage: transaction.remarks,
                      rDate:
                          "${transaction.dateTime.day}/${transaction.dateTime.month}",
                      rTime:
                          "${transaction.dateTime.hour.toString().padLeft(2, '0')}:${transaction.dateTime.minute.toString().padLeft(2, '0')}",
                    ),
            );
          },
        );
      }),

      floatingActionButton: FloatingActionButton(
        backgroundColor: Color(0x7C000000),
        foregroundColor: Colors.white,
        elevation: 10,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
        onPressed: () {
          Get.toNamed(AppRoutes.amountPage, arguments: Get.arguments);
        },
        child: Icon(CupertinoIcons.add, size: 26, fontWeight: FontWeight.bold),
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
      margin: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          SizedBox(width: Get.size.width * .3), // Offset for left side
          Flexible(
            child: Container(
              padding: EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.red.shade50,
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(16),
                  bottomLeft: Radius.circular(16),
                  topRight: Radius.circular(16),
                ),
                border: Border.all(color: Colors.red.shade100),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        "-$sAmount",
                        style: TextStyle(
                          color: Colors.red,
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      SizedBox(width: 4),
                      Icon(Icons.arrow_upward, size: 14, color: Colors.red),
                    ],
                  ),
                  if (sMessage.isNotEmpty)
                    Padding(
                      padding: EdgeInsets.symmetric(vertical: 4),
                      child: Text(
                        sMessage,
                        style: TextStyle(color: Colors.black87),
                      ),
                    ),
                  Divider(height: 12, thickness: 0.5),
                  Text(
                    "$sDate • $sTime",
                    style: TextStyle(color: Colors.grey.shade600, fontSize: 11),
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
      margin: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          Flexible(
            child: Container(
              padding: EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.green.shade50,
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(16),
                  bottomRight: Radius.circular(16),
                  topRight: Radius.circular(16),
                ),
                border: Border.all(color: Colors.green.shade100),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(Icons.arrow_downward, size: 14, color: Colors.green),
                      SizedBox(width: 4),
                      Text(
                        "+$rAmount",
                        style: TextStyle(
                          color: Colors.green,
                          fontSize: 18,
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
                        style: TextStyle(color: Colors.black87),
                      ),
                    ),
                  Divider(height: 12, thickness: 0.5),
                  Text(
                    "$rDate • $rTime",
                    style: TextStyle(color: Colors.grey.shade600, fontSize: 11),
                  ),
                ],
              ),
            ),
          ),
          SizedBox(width: Get.size.width * .3), // Offset for right side
        ],
      ),
    );
  }
}
