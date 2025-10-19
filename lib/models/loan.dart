import 'package:hive/hive.dart';

part 'loan.g.dart';

@HiveType(typeId: 0)
class Loan extends HiveObject {
  @HiveField(0)
  late String name;

  @HiveField(1)
  late String phone;

  @HiveField(2)
  late String address;

  @HiveField(3)
  late double principalAmount;

  @HiveField(4)
  late double interestRatePerMonth;

  @HiveField(5)
  late DateTime loanTakenDate;

  Loan({
    required this.name,
    required this.phone,
    required this.address,
    required this.principalAmount,
    required this.interestRatePerMonth,
    required this.loanTakenDate,
  });

  Map<String, dynamic> toMap() {
    return {
      'name': name,
      'phone': phone,
      'address': address,
      'principalAmount': principalAmount,
      'interestRatePerMonth': interestRatePerMonth,
      'loanTakenDate': loanTakenDate.toIso8601String(),
    };
  }

  factory Loan.fromMap(Map<String, dynamic> map) {
    return Loan(
      name: map['name'] as String,
      phone: map['phone'] as String,
      address: map['address'] as String,
      principalAmount: map['principalAmount'] as double,
      interestRatePerMonth: map['interestRatePerMonth'] as double,
      loanTakenDate: DateTime.parse(map['loanTakenDate'] as String),
    );
  }
}