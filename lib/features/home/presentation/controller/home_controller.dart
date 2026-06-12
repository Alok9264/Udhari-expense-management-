import 'dart:developer';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:flutter_native_contact_picker/flutter_native_contact_picker.dart';
import 'package:flutter_native_contact_picker/model/contact.dart';
import 'package:get/get.dart';
import 'package:sqflite/sqflite.dart';
import 'package:udhari/features/data/data_model.dart';

class HomeController extends GetxController {
  Database? _database;

  final contactList = <ContactDataModel>[].obs;
  final filteredContactList = <ContactDataModel>[].obs;
  final totalGive = 0.0.obs;
  final totalGet = 0.0.obs;

  //Controllers............................................................
  final nameController = TextEditingController();
  final numberController = TextEditingController();

  // Clear controllers after saving........................................
  void clearControllers() {
    nameController.clear();
    numberController.clear();
  }

  final String _tableName = "ContactDetails";
  final String _transactionTable = "transactionPayment";
  final String _id = "id";
  final String _name = "name";
  final String _number = "number";

  @override
  void onInit() {
    _loadDatabase();
    init();
    super.onInit();
  }

  Future<void> _loadDatabase() async {
    var dbPath = await getDatabasesPath();
    var path = "$dbPath/contactDetail.db";

    var db = await openDatabase(
      path,
      version: 3,
      onCreate: (db, version) async {
        await db.execute(
          'CREATE TABLE $_tableName ($_id INTEGER PRIMARY KEY AUTOINCREMENT, $_name TEXT, $_number TEXT)',
        );
        await db.execute(
          "CREATE TABLE $_transactionTable (id INTEGER PRIMARY KEY AUTOINCREMENT,user_id INTEGER,is_send INTEGER,amount REAL, remarks TEXT,date_time INTEGER)",
        );
      },
      onUpgrade: (db, oldVersion, newVersion) async {
        if (oldVersion < 3) {
          await db.execute(
            "CREATE TABLE IF NOT EXISTS $_transactionTable (id INTEGER PRIMARY KEY AUTOINCREMENT,user_id INTEGER,is_send INTEGER,amount REAL, remarks TEXT,date_time INTEGER)",
          );
        }
      },
    );
    _database = db;
    refreshPage();
    print("DEBUG: Give: ${totalGive.value}, Get: ${totalGet.value}");
  }

  //loadContact List in Table................................................
  Future<void> _loadContactList() async {
    if (_database == null) {
      Get.snackbar("Error", "Database Not found");
      return;
    }

    final records = await _database!.rawQuery('''
SELECT 
    c.$_id,
    c.$_name,
    c.$_number,

    IFNULL(
        SUM(CASE 
            WHEN t.is_send = 1 THEN t.amount 
            ELSE 0 
        END), 
    0.0) AS total_credit,

    -- Catching both 0 and 2 as received payments
    IFNULL(
        SUM(CASE 
            WHEN t.is_send != 1 THEN t.amount 
            ELSE 0 
        END), 
    0.0) AS total_debit,

    -- Balance = (What you gave) - (What you got back)
    IFNULL(
        SUM(CASE 
            WHEN t.is_send = 1 THEN t.amount 
            ELSE 0 
        END), 
    0.0)
    -
    IFNULL(
        SUM(CASE 
            WHEN t.is_send != 1 THEN t.amount 
            ELSE 0 
        END), 
    0.0) AS balance

FROM $_tableName c
LEFT JOIN $_transactionTable t ON t.user_id = c.$_id
GROUP BY c.$_id
''');

    // Map records to your list
    contactList.assignAll(records.map((e) => ContactDataModel.fromMap(e)));
    filteredContactList.assignAll(contactList);
  }

  //filtering method...........................................................
  void filterContacts(String query) {
    if (query.isEmpty) {
      filteredContactList.assignAll(contactList);
    } else {
      filteredContactList.assignAll(
        contactList.where(
          (contact) =>
              contact.fullName.toLowerCase().contains(query.toLowerCase()) ||
              contact.selectedPhoneNumber.contains(query),
        ),
      );
    }
  }

  //Save Data.................................................................
  Future<void> saveContactDetails(ContactDataModel model) async {
    if (_database == null) {
      Get.snackbar("Error", "Database Not found");
      return;
    }
    // Optional: remove spaces from phone number
    String phoneNumber = model.selectedPhoneNumber.replaceAll(" ", "");
    // Check duplicate number
    final value = await _database?.rawQuery(
      'SELECT number FROM $_tableName WHERE number = ?',
      [phoneNumber],
    );
    if (value != null && value.isNotEmpty) {
      Get.snackbar("Error", "Number already exists");
      return;
    }
    // Save cleaned number
    model.selectedPhoneNumber = phoneNumber;
    final insertResult = await _database?.insert(_tableName, model.toMap());
    print("Result is $insertResult");
    if (insertResult != null && insertResult > 0) {
      _loadContactList();
      Get.snackbar("Success", "Contact Saved");
    } else {
      Get.snackbar("Error", "Contact Not Saved");
    }
  }

  //refresh the page.........................................................
  Future<void> refreshPage() async {
    await _loadContactList();
    double tempGive = 0.0;
    double tempGet = 0.0;
    for (var contact in contactList) {
      double bl = contact.balance ?? 0.0;
      if (bl > 0) {
        tempGet += bl;
      } else if (bl < 0) {
        tempGive += bl.abs();
      }
      log("${contact.fullName} Balance: $bl");
    }

    totalGive.value = tempGive;
    totalGet.value = tempGet;

    log("DEBUG UPDATED: Give: ${totalGive.value}, Get: ${totalGet.value}");
  }

  //print selected contact...................................................
  Future<void> getContactDetail() async {
    final contactPicker = FlutterNativeContactPicker();
    Contact? contact = await contactPicker.selectContact();

    if (contact != null) {
      saveContactDetails(
        ContactDataModel(
          fullName: contact.fullName ?? "Unknow",
          selectedPhoneNumber: contact.phoneNumbers?.first ?? "",
        ),
      );
    }

    print(contact?.fullName);
    print(contact?.phoneNumbers);
  }

  //delete the user form the database........................................
  Future<void> deleteCustomer(int customerId) async {
    if (_database == null) {
      Get.snackbar("Error", "Database Not found");
      return;
    }

    try {
      //userTransection delete...................
      await _database!.delete(
        _transactionTable,
        where: 'user_id = ?',
        whereArgs: [customerId],
      );

      //userTable delete...................
      await _database!.delete(
        _tableName,
        where: 'id = ?',
        whereArgs: [customerId],
      );

      //Refresh the UI....................
      await refreshPage();
      Get.snackbar(
        "Deleted",
        "Customer record removed successfully",
        snackPosition: SnackPosition.BOTTOM,
      );
    } catch (e) {
      Get.snackbar("Error", "Failed to delete record: $e");
    }
  }
}

//FirebaseMessaging(Notification Token).......................................
final _messaging = FirebaseMessaging.instance;

Future<void> init() async {
  var token = await _messaging.getToken();
  log("Notification serivces: $token");
}
