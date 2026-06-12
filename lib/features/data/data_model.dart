class ContactDataModel {
  int? id;
  String fullName;
  String selectedPhoneNumber;

  // ADD THESE FIELDS
  double? totalCredit;
  double? totalDebit;
  double? balance;

  ContactDataModel({
    this.id,
    required this.fullName,
    required this.selectedPhoneNumber,
    this.totalCredit, // Initialize them here
    this.totalDebit,
    this.balance,
  });

  factory ContactDataModel.fromMap(Map<String, dynamic> map) {
    return ContactDataModel(
      id: map['id'],
      fullName: map['name'] ?? "Unknown",
      selectedPhoneNumber: map['number'] ?? "",
      totalCredit: (map['total_credit'] as num? ?? 0.0).toDouble(),
      totalDebit: (map['total_debit'] as num? ?? 0.0).toDouble(),
      balance: (map['balance'] as num? ?? 0.0).toDouble(),
    );
  }

  Map<String, dynamic> toMap() {
    return {
      if (id != null) 'id': id,
      'name': fullName,
      'number': selectedPhoneNumber,
    };
  }
}

//TransactionModel.................................................
class TransactionModel {
  int? id;
  int userId;
  int isSend;
  double amount;
  String remarks;
  DateTime dateTime;

  TransactionModel({
    this.id,
    required this.userId,
    required this.isSend,
    required this.amount,
    required this.remarks,
    required this.dateTime,
  });

  factory TransactionModel.fromMap(Map<String, dynamic> map) {
    return TransactionModel(
      id: map['id'],
      userId: map['user_id'],
      isSend: map['is_send'],
      amount: map['amount'],
      remarks: map['remarks'],
      dateTime: map['date_time'] != null
          ? DateTime.fromMillisecondsSinceEpoch(map['date_time'] as int)
          : DateTime.now(),
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'user_id': userId,
      'is_send': isSend,
      'amount': amount,
      'remarks': remarks,
      'date_time': dateTime.millisecondsSinceEpoch,
    };
  }
}
