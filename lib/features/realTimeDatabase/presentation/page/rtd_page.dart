import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:udhari/features/realTimeDatabase/presentation/controller/rtd_controller.dart';

class RtdPage extends GetWidget<RtdController> {
  const RtdPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.tealAccent,
        title: Text("Real Time Database"),
        actions: [
          ElevatedButton(onPressed: _showBottomSheet, child: Text("Add")),
        ],
      ),

      body: Obx(() {
        return ListView.builder(
          itemCount: controller.contactList.length,
          itemBuilder: (context, index) {
            final contact = controller.contactList[index];
            return ListTile(
              onTap: () {
                controller.nameController.text = contact.name;
                controller.numberController.text = contact.mobile;

                // When they click 'Save' in your BottomSheet for editing:
                controller.updateItem(contact);
              },
              title: Text(contact.name),
              subtitle: Text(contact.mobile),
            );
          },
        );
      }),
    );
  }

  void _showBottomSheet() {
    Get.bottomSheet(
      isScrollControlled: true,
      backgroundColor: Colors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      Padding(
        padding: const EdgeInsets.all(20),
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: controller.nameController,
                decoration: InputDecoration(labelText: 'Name'),
              ),
              SizedBox(height: 10),
              TextField(
                controller: controller.numberController,
                decoration: InputDecoration(labelText: 'Mobile'),
              ),
              SizedBox(height: 20),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    controller.saveData();
                    // controller.updateItem(contact);
                    Get.back();
                  },
                  child: Text('Save'),
                ),
              ),
              SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}
