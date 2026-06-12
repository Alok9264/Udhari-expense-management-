import 'package:get/get.dart';
import 'package:sqflite/sqflite.dart';
import 'package:udhari/features/data/data_model.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../home/presentation/controller/home_controller.dart';

class IndividualController extends GetxController {
  Database? _database;

  late ContactDataModel item;

  final transactionList = <TransactionModel>[].obs;

  final String _transactionTable = "transactionPayment";

  @override
  void onInit() {
    item = Get.arguments;
    _loadDataBase();
    super.onInit();
  }

  Future<void> _loadDataBase() async {
    var path = await getDatabasesPath();
    _database = await openDatabase("$path/contactDetail.db");
    _loadTransactionList();
  }

  Future<void> _loadTransactionList() async {
    if (_database == null) {
      Get.snackbar("Errr", "Database Not found");
      return;
    }
    final records = await _database?.query(
      _transactionTable,
      where: 'user_id = ?',
      whereArgs: [item.id],
    );

    print("Result is $records");
    if (records != null) {
      transactionList.assignAll(
        records.map((e) => TransactionModel.fromMap(e)),
      );
    }
    print("${transactionList.length}");
  }

  //Save Data.................................................................
  Future<void> saveTransactionDetails(TransactionModel model) async {
    if (_database == null) {
      Get.snackbar("Errr", "Database Not found");
      return;
    }
    final result = await _database?.insert(_transactionTable, model.toMap());
    print("Result is $result");
    if (result != null && result > 0) {
      _loadTransactionList();
      Get.snackbar("Success", "transaction Saved");
    } else {
      Get.snackbar("Errr", "transaction Not Saved");
    }
  }

  //open phone dialer.........................................................
  Future<void> openDialer(String phoneNumber) async {
    // Use the 'tel' scheme followed by the phone number
    final Uri launchUri = Uri(scheme: 'tel', path: phoneNumber);

    if (await canLaunchUrl(launchUri)) {
      await launchUrl(launchUri, mode: LaunchMode.externalApplication);
    } else {
      throw 'Could not launch $launchUri';
    }
  }

  //Deleting a Single Transaction...........................................
  Future<void> deleteTransaction(int transactionId) async {
    if (_database == null) return;

    try {
      await _database!.delete(
        _transactionTable,
        where: 'id = ?',
        whereArgs: [transactionId],
      );

      // Re-load the local chat profile screen list views
      final records = await _database?.query(
        _transactionTable,
        where: 'user_id = ?',
        whereArgs: [item.id],
        orderBy: 'date_time DESC',
      );

      if (records != null) {
        transactionList.assignAll(
          records.map((e) => TransactionModel.fromMap(e)),
        );
      }
      // Refresh global home screen aggregates instantly
      Get.find<HomeController>().refreshPage();
    } catch (e) {
      Get.snackbar("Error", "Could not remove transaction log record");
    }
  }
}
