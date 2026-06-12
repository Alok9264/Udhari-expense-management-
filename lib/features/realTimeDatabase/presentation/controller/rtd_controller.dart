import 'dart:developer';

import 'package:firebase_database/firebase_database.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:udhari/features/realTimeDatabase/data/model/contactModel.dart';

class RtdController extends GetxController {
  // FirebaseDatabase database = FirebaseDatabase.instance;

  final nameController = TextEditingController();
  final numberController = TextEditingController();

  var contactList = <Contactmodel>[].obs;

  @override
  void onInit() {
    // _saveData();
    _readData();
    super.onInit();
  }

  void saveData() {
    DatabaseReference ref = FirebaseDatabase.instance.ref();
    ref.push().set({
      "name": nameController.text,
      "mobile": numberController.text,
    });

    nameController.clear();
    numberController.clear();

    print("refUrl : ${ref.path}");
  }

  void _readData() {
    DatabaseReference ref = FirebaseDatabase.instance.ref();

    ref.onValue.listen((event) {
      var snapshot = event.snapshot;
      if (snapshot.exists) {
        var children = snapshot.children;
        contactList.clear();
        for (var item in children) {
          var key = item.key;
          Map<String, dynamic> value = item.value as Map<String, dynamic>;
          var model = Contactmodel(
            key: key ?? "",
            name: value['name'] ?? "",
            mobile: value['mobile'],
          );
          contactList.add(model);
        }
      }
    });
  }

  updateItem(Contactmodel model) {
    DatabaseReference ref = FirebaseDatabase.instance.ref(model.key);
    ref.update({"name": model.name, "mobile": model.mobile});
  }

  deleteItem(Contactmodel model) async {
    DatabaseReference ref = FirebaseDatabase.instance.ref(model.key);
    await ref.remove();
  }
}
