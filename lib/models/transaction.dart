import 'currency.dart';

enum TransactionType { income, expense }

class Transaction {
  final String id;
  final String accountId;
  final TransactionType type;
  final double amount;
  final AppCurrency currency;
  final String category;
  final String? note;
  final DateTime date;

  Transaction({
    required this.id,
    required this.accountId,
    required this.type,
    required this.amount,
    required this.currency,
    required this.category,
    this.note,
    required this.date,
  });

  Map<String, dynamic> toJson() => {
        'id': id,
        'accountId': accountId,
        'type': type.name,
        'amount': amount,
        'currency': currency.name,
        'category': category,
        'note': note,
        'date': date.toIso8601String(),
      };

  factory Transaction.fromJson(Map<String, dynamic> json) => Transaction(
        id: json['id'],
        accountId: json['accountId'],
        type: TransactionType.values.byName(json['type']),
        amount: (json['amount'] as num).toDouble(),
        currency: AppCurrency.values.byName(json['currency']),
        category: json['category'],
        note: json['note'],
        date: DateTime.parse(json['date']),
      );
}
