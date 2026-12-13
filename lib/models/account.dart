import 'currency.dart';

enum AccountType { cash, bank, card, other }

class Account {
  final String id;
  final String name;
  final AccountType type;
  final AppCurrency currency;
  double balance;

  Account({
    required this.id,
    required this.name,
    required this.type,
    required this.currency,
    this.balance = 0.0,
  });

  Account copyWith({
    String? id,
    String? name,
    AccountType? type,
    AppCurrency? currency,
    double? balance,
  }) {
    return Account(
      id: id ?? this.id,
      name: name ?? this.name,
      type: type ?? this.type,
      currency: currency ?? this.currency,
      balance: balance ?? this.balance,
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'name': name,
        'type': type.name,
        'currency': currency.name,
        'balance': balance,
      };

  factory Account.fromJson(Map<String, dynamic> json) => Account(
        id: json['id'],
        name: json['name'],
        type: AccountType.values.byName(json['type']),
        currency: AppCurrency.values.byName(json['currency']),
        balance: (json['balance'] as num).toDouble(),
      );
}
