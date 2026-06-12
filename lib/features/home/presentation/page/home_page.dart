import 'package:flutter/cupertino.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:udhari/core/routes/app_routes.dart';
import 'package:udhari/features/home/presentation/controller/home_controller.dart';

import '../../../data/data_model.dart';

class HomePage extends GetWidget<HomeController> {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.purple.shade100,
      appBar: AppBar(
        backgroundColor: Colors.white,
        automaticallyImplyLeading: false,
        title: ShaderMask(
          blendMode: BlendMode.srcIn,
          shaderCallback: (bounds) => LinearGradient(
            colors: [Colors.black, Colors.greenAccent],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ).createShader(Rect.fromLTWH(0, 0, bounds.width, bounds.height)),
          child: Text(
            "UDHARI",
            style: TextStyle(
              fontSize: 28,
              fontWeight: FontWeight.bold,
              color: Colors.white,
              letterSpacing: 1.2,
            ),
          ),
        ),
        actions: [
          IconButton(
            onPressed: () {},
            icon: Icon(Icons.settings_outlined, color: Colors.black54),
          ),
        ],
      ),

      body: Column(
        children: [
          Obx(
            () => Container(
              color: Colors.purple.shade100,
              child: Row(
                children: [
                  _moneyContainer(
                    titleType: 'YOU HAVE TO GIVE',
                    money: controller.totalGive.value.toStringAsFixed(0),
                    color: Colors.redAccent,
                    bgColor: Colors.red.shade50,
                  ),
                  _moneyContainer(
                    titleType: 'YOU WILL GET BACK',
                    money: controller.totalGet.value.toStringAsFixed(0),
                    color: Colors.green.shade700,
                    bgColor: Colors.green.shade50,
                  ),
                ],
              ),
            ),
          ),

          Padding(
            padding: EdgeInsets.symmetric(horizontal: 15, vertical: 10),
            child: TextField(
              onChanged: (value) => controller.filterContacts(value),
              decoration: InputDecoration(
                hintText: "Search customer...",
                prefixIcon: Icon(Icons.search, size: 20),
                filled: true,
                fillColor: Colors.white,
                contentPadding: EdgeInsets.symmetric(vertical: 0),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
          ),

          Expanded(
            child: Obx(() {
              if (controller.filteredContactList.isEmpty) {
                return Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.people_outline,
                        size: 80,
                        color: Colors.grey.shade300,
                      ),
                      SizedBox(height: 16),
                      Text(
                        "No contact found",
                        style: TextStyle(
                          color: Colors.grey,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                );
              }
              return ListView.separated(
                padding: EdgeInsets.symmetric(horizontal: 16),
                itemCount: controller.filteredContactList.length,
                separatorBuilder: (context, index) => SizedBox(height: 2),
                itemBuilder: (context, index) {
                  final item = controller.filteredContactList[index];
                  return Container(
                    margin: EdgeInsets.only(bottom: 8),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: ListTile(
                      onTap: () async {
                        await Get.toNamed(
                          AppRoutes.individualDetailPage,
                          arguments: item,
                        );
                        controller.refreshPage();
                      },
                      //LongPress to delete the Customer........................
                      onLongPress: () {
                        Get.defaultDialog(
                          title: "Delete Customer?",
                          middleText:
                              "Are you sure you want to delete ${item.fullName}? "
                              "This will erase all their transaction records permanently.",
                          textConfirm: "Delete",
                          textCancel: "Cancel",
                          confirmTextColor: Colors.white,
                          buttonColor: Colors.redAccent,
                          onConfirm: () {
                            if (item.id != null) {
                              controller.deleteCustomer(item.id!);
                              Get.back();
                            }
                          },
                        );
                      },
                      leading: CircleAvatar(
                        backgroundColor: Colors.blue.shade50,
                        child: Text(
                          item.fullName[0].toUpperCase(),
                          style: TextStyle(
                            color: Colors.blue.shade700,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      title: Text(
                        item.fullName,
                        style: TextStyle(
                          fontWeight: FontWeight.w600,
                          fontSize: 16,
                        ),
                      ),
                      subtitle: Text(
                        item.selectedPhoneNumber,
                        style: TextStyle(fontSize: 12),
                      ),
                      trailing: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          // Get the contact's balance (default to 0.0 if null)
                          (() {
                            final balance = item.balance ?? 0.0;

                            // If balance is 0, show a neutral indicator
                            if (balance == 0) {
                              return const Text(
                                "₹0",
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  color: Colors.grey,
                                  fontSize: 14,
                                ),
                              );
                            }

                            // If balance is positive, you will get money back (Green)
                            // If balance is negative, you owe money (Red)
                            final isGettingBack = balance > 0;
                            final displayColor = isGettingBack
                                ? Colors.green.shade700
                                : Colors.redAccent;
                            final prefix = isGettingBack ? "+" : "-";

                            return Text(
                              "$prefix ₹${balance.abs().toStringAsFixed(0)}",
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                color: displayColor,
                                fontSize: 14,
                              ),
                            );
                          })(),
                          const SizedBox(width: 4),
                          const Icon(
                            Icons.chevron_right,
                            size: 20,
                            color: Colors.grey,
                          ),
                        ],
                      ),
                    ),
                  );
                },
              );
            }),
          ),
        ],
      ),

      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.white,
        foregroundColor: Colors.green,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
        onPressed: _showBottomSheet,
        child: Icon(CupertinoIcons.add, size: 26, fontWeight: FontWeight.bold),
      ),
    );
  }

  Expanded _moneyContainer({
    required String titleType,
    required String money,
    required Color color,
    required Color bgColor,
  }) {
    return Expanded(
      child: Container(
        margin: EdgeInsets.symmetric(horizontal: 10, vertical: 10),
        padding: EdgeInsets.symmetric(horizontal: 8, vertical: 10),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(10),
        ),
        child: Column(
          children: [
            Text(
              titleType,
              style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold),
            ),
            Text(
              "₹ $money",
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: color,
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _showBottomSheet() {
    Get.bottomSheet(
      Container(
        padding: EdgeInsets.symmetric(vertical: 20),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(20),
            topRight: Radius.circular(20),
          ),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              "Add New",
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 20),
            ListTile(
              leading: Icon(Icons.contacts, color: Colors.redAccent),
              title: Text("Select from Contacts"),
              onTap: () {
                Get.back();
                controller.getContactDetail();
              },
            ),
            ListTile(
              leading: Icon(Icons.edit, color: Colors.green),
              title: Text("Add Manually"),
              onTap: () {
                Get.back();
                _abbNewContact();
              },
            ),
            SizedBox(height: 20),
          ],
        ),
      ),
      isScrollControlled: true,
    );
  }

  void _abbNewContact() {
    Get.bottomSheet(
      Container(
        padding: EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              "Add new contact",
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 15),

            TextField(
              controller: controller.nameController,
              style: TextStyle(color: Colors.black),
              decoration: InputDecoration(
                labelText: "Full name",
                labelStyle: TextStyle(color: Colors.black),
                filled: true,
                fillColor: Colors.purple.shade50,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),

            SizedBox(height: 15),

            TextField(
              controller: controller.numberController,
              keyboardType: TextInputType.phone,
              style: TextStyle(color: Colors.black),
              decoration: InputDecoration(
                labelText: "Phone number",
                labelStyle: TextStyle(color: Colors.black),
                filled: true,
                fillColor: Colors.purple.shade50,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
            SizedBox(height: 15),

            ElevatedButton(
              style: ElevatedButton.styleFrom(
                minimumSize: Size(Get.size.width * .9, 50),
                backgroundColor: Colors.black,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              onPressed: () async {
                Get.back();
                if (controller.nameController.text.isNotEmpty &&
                    controller.numberController.text.isNotEmpty) {
                  await controller.saveContactDetails(
                    ContactDataModel(
                      fullName: controller.nameController.text,
                      selectedPhoneNumber: controller.numberController.text,
                    ),
                  );
                  controller.clearControllers();
                } else {
                  Get.snackbar("Error", "Please fill all fields");
                }
              },
              child: Text(
                "SAVE CONTACT",
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 1,
                ),
              ),
            ),
            SizedBox(height: 10),
          ],
        ),
      ),
      isScrollControlled: true,
    );
  }
}
