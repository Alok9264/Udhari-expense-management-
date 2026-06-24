import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:udhari/core/routes/app_routes.dart';
import 'package:udhari/features/home/presentation/controller/home_controller.dart';
import '../../../data/data_model.dart';

class HomePage extends GetWidget<HomeController> {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    const primaryDarkGreen = Color(0xFF0F5132);
    const accentGreen = Color(0xFF81C784);
    const matteDark = Color(0xFF111A12);
    const scaffoldBg = Color(0xFFF5F8F6);

    return Scaffold(
      backgroundColor: scaffoldBg,
      appBar: AppBar(
        backgroundColor: primaryDarkGreen,
        automaticallyImplyLeading: false,
        elevation: 0,
        title: Row(
          children: [
            Text(
              "Udhari",
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.w800,
                color: Colors.white,
                letterSpacing: -0.5,
              ),
            ),
            Text(
              "Plus",
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.w800,
                color: accentGreen,
                letterSpacing: -0.5,
              ),
            ),
          ],
        ),
        actions: [
          PopupMenuButton<String>(
            icon: Icon(Icons.more_vert, size: 24, color: scaffoldBg),
            onSelected: (value) {
              switch (value) {
                case 'about':
                  Get.toNamed(AppRoutes.about);
                  break;

                case 'privacy':
                  Get.toNamed(AppRoutes.privacy);
                  break;
              }
            },
            itemBuilder: (context) => [
              PopupMenuItem(value: 'about', child: Text('About UdhariPlus')),
              PopupMenuItem(value: 'privacy', child: Text('Privacy Policy')),
            ],
          ),
        ],
      ),
      body: Column(
        children: [
          // 1. Core Header Balance Summary Layout Block
          Obx(
            () => Container(
              padding: EdgeInsets.only(bottom: 20, left: 6, right: 6),
              decoration: BoxDecoration(
                color: primaryDarkGreen,
                borderRadius: BorderRadius.only(
                  bottomLeft: Radius.circular(24),
                  bottomRight: Radius.circular(24),
                ),
              ),
              child: Row(
                children: [
                  _moneyContainer(
                    titleType: 'YOU HAVE TO GIVE',
                    money: controller.totalGive.value.toStringAsFixed(0),
                    color: Colors.redAccent.shade700,
                  ),
                  _moneyContainer(
                    titleType: 'YOU WILL GET BACK',
                    money: controller.totalGet.value.toStringAsFixed(0),
                    color: Color(0xFF2E7D32),
                  ),
                ],
              ),
            ),
          ),

          // 2. Modern Customer Searching Field
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 16, vertical: 16),
            child: Container(
              decoration: BoxDecoration(
                boxShadow: [
                  BoxShadow(
                    color: Colors.black12,
                    blurRadius: 10,
                    offset: Offset(0, 4),
                  ),
                ],
              ),
              child: TextField(
                onChanged: (value) => controller.filterContacts(value),
                style: TextStyle(color: matteDark),
                decoration: InputDecoration(
                  hintText: "Search customer...",
                  hintStyle: TextStyle(color: Colors.grey),
                  prefixIcon: Icon(
                    Icons.search,
                    size: 22,
                    color: primaryDarkGreen,
                  ),
                  filled: true,
                  fillColor: Colors.white,
                  contentPadding: EdgeInsets.symmetric(vertical: 14),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(14),
                    borderSide: BorderSide(color: Colors.grey.shade200),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(14),
                    borderSide: BorderSide(color: primaryDarkGreen, width: 1.5),
                  ),
                ),
              ),
            ),
          ),

          // 3. Customer List Pipeline Rendering Area
          Expanded(
            child: Obx(() {
              if (controller.filteredContactList.isEmpty) {
                return Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.people_outline,
                        size: 70,
                        color: Colors.grey.shade300,
                      ),
                      SizedBox(height: 12),
                      Text(
                        "No contacts logged yet",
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
              return ListView.separated(
                padding: EdgeInsets.symmetric(horizontal: 16, vertical: 4),
                itemCount: controller.filteredContactList.length,
                separatorBuilder: (context, index) => SizedBox(height: 10),
                itemBuilder: (context, index) {
                  final item = controller.filteredContactList[index];
                  final balance = item.balance ?? 0.0;

                  // Define trailing text metadata states dynamically
                  Color displayColor = Colors.grey;
                  String prefix = "";
                  if (balance > 0) {
                    displayColor = Color(0xFF2E7D32);
                    prefix = "+ ";
                  } else if (balance < 0) {
                    displayColor = Colors.redAccent.shade700;
                    prefix = "- ";
                  }
                  return Container(
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: Colors.grey.shade100),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withAlpha(8),
                          blurRadius: 8,
                          offset: Offset(0, 2),
                        ),
                      ],
                    ),
                    child: ListTile(
                      contentPadding: EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 4,
                      ),
                      onTap: () async {
                        await Get.toNamed(
                          AppRoutes.individualDetailPage,
                          arguments: item,
                        );
                        controller.refreshPage();
                      },
                      onLongPress: () {
                        Get.defaultDialog(
                          title: "Delete Customer?",
                          titleStyle: TextStyle(
                            fontWeight: FontWeight.bold,
                            color: matteDark,
                          ),
                          middleText:
                              "Are you sure you want to delete ${item.fullName}? All transaction history will be permanently wiped.",
                          textConfirm: "Delete",
                          textCancel: "Cancel",
                          confirmTextColor: Colors.white,
                          buttonColor: Colors.redAccent.shade700,
                          cancelTextColor: matteDark,
                          onConfirm: () {
                            if (item.id != null) {
                              controller.deleteCustomer(item.id!);
                              Get.back();
                            }
                          },
                        );
                      },
                      leading: CircleAvatar(
                        radius: 22,
                        backgroundColor: primaryDarkGreen.withOpacity(0.1),
                        child: Text(
                          item.fullName.isNotEmpty
                              ? item.fullName[0].toUpperCase()
                              : "?",
                          style: TextStyle(
                            color: primaryDarkGreen,
                            fontWeight: FontWeight.bold,
                            fontSize: 16,
                          ),
                        ),
                      ),
                      title: Text(
                        item.fullName,
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                          color: matteDark,
                        ),
                      ),
                      subtitle: Padding(
                        padding: EdgeInsets.only(top: 4),
                        child: Text(
                          item.selectedPhoneNumber,
                          style: TextStyle(
                            fontSize: 13,
                            color: Colors.grey.shade600,
                          ),
                        ),
                      ),
                      trailing: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            balance == 0
                                ? "₹0"
                                : "$prefix₹${balance.abs().toStringAsFixed(0)}",
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              color: displayColor,
                              fontSize: 15,
                            ),
                          ),
                          SizedBox(width: 6),
                          Icon(
                            Icons.chevron_right,
                            size: 18,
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

      floatingActionButton: FloatingActionButton.extended(
        backgroundColor: primaryDarkGreen,
        foregroundColor: Colors.white,
        elevation: 4,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        onPressed: _showBottomSheet,
        icon: Icon(CupertinoIcons.add, size: 20, fontWeight: FontWeight.bold),
        label: Text(
          "ADD ENTRY",
          style: TextStyle(fontWeight: FontWeight.bold, letterSpacing: 0.5),
        ),
      ),
    );
  }

  Expanded _moneyContainer({
    required String titleType,
    required String money,
    required Color color,
  }) {
    return Expanded(
      child: Container(
        margin: EdgeInsets.symmetric(horizontal: 8, vertical: 8),
        padding: EdgeInsets.symmetric(horizontal: 12, vertical: 14),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.06),
              blurRadius: 10,
              offset: Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              titleType,
              style: TextStyle(
                fontSize: 11,
                fontWeight: FontWeight.w700,
                color: Colors.grey.shade500,
                letterSpacing: 0.3,
              ),
            ),
            SizedBox(height: 6),
            Text(
              "₹$money",
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w800,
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
        padding: EdgeInsets.symmetric(vertical: 24, horizontal: 16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(24),
            topRight: Radius.circular(24),
          ),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              child: Text(
                "Create New Transaction Ledger",
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF111A12),
                ),
              ),
            ),
            SizedBox(height: 12),
            ListTile(
              leading: Container(
                padding: EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: Colors.blue.shade50,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(Icons.contacts, color: Colors.blue),
              ),
              title: Text(
                "Select from Device Contacts",
                style: TextStyle(fontWeight: FontWeight.w600),
              ),
              subtitle: Text("Import details directly from address directory"),
              onTap: () {
                Get.back();
                controller.getContactDetail();
              },
            ),
            SizedBox(height: 8),
            ListTile(
              leading: Container(
                padding: EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: Colors.orange.shade50,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(Icons.edit, color: Colors.orange),
              ),
              title: Text(
                "Add Customer Manually",
                style: TextStyle(fontWeight: FontWeight.w600),
              ),
              subtitle: Text(
                "Type name and mobile identifier specifications manually",
              ),
              onTap: () {
                Get.back();
                _addNewContact();
              },
            ),
            SizedBox(height: 16),
          ],
        ),
      ),
      isScrollControlled: true,
    );
  }

  void _addNewContact() {
    Get.bottomSheet(
      Container(
        padding: EdgeInsets.only(
          top: 24,
          left: 24,
          right: 24,
          bottom:
              Get.mediaQuery.viewInsets.bottom +
              24, // Adapts layout contextually above keyboard layouts
        ),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Add New Customer",
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Color(0xFF111A12),
              ),
            ),
            SizedBox(height: 20),
            TextField(
              controller: controller.nameController,
              style: TextStyle(color: Color(0xFF111A12)),
              decoration: InputDecoration(
                labelText: "Full Name",
                labelStyle: TextStyle(color: Colors.grey),
                filled: true,
                fillColor: Colors.grey.shade50,
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide(color: Colors.grey.shade200),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide(color: Color(0xFF0F5132), width: 1.5),
                ),
              ),
            ),
            SizedBox(height: 16),
            TextField(
              controller: controller.numberController,
              keyboardType: TextInputType.phone,
              style: TextStyle(color: Color(0xFF111A12)),
              decoration: InputDecoration(
                labelText: "Phone Number",
                labelStyle: TextStyle(color: Colors.grey),
                filled: true,
                fillColor: Colors.grey.shade50,
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide(color: Colors.grey.shade200),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide(color: Color(0xFF0F5132), width: 1.5),
                ),
              ),
            ),
            SizedBox(height: 24),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                minimumSize: Size(Get.size.width, 52),
                backgroundColor: Color(0xFF0F5132),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14),
                ),
                elevation: 0,
              ),
              onPressed: () async {
                if (controller.nameController.text.trim().isNotEmpty &&
                    controller.numberController.text.trim().isNotEmpty) {
                  Get.back();
                  await controller.saveContactDetails(
                    ContactDataModel(
                      fullName: controller.nameController.text.trim(),
                      selectedPhoneNumber: controller.numberController.text
                          .trim(),
                    ),
                  );
                  controller.clearControllers();
                } else {
                  Get.snackbar(
                    "Missing Information",
                    "Please populate name and number criteria fields.",
                    snackPosition: SnackPosition.BOTTOM,
                    backgroundColor: Colors.redAccent,
                    colorText: Colors.white,
                  );
                }
              },
              child: Text(
                "SAVE SECURELY",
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
      isScrollControlled: true,
    );
  }
}
