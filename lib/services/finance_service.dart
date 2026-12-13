import 'package:flutter/foundation.dart';
import 'package:uuid/uuid.dart';
import '../models/account.dart';
import '../models/currency.dart';
import '../models/transaction.dart';

class FinanceService extends ChangeNotifier {
  final List<Account> _accounts = [];
  final List<Transaction> _transactions = [];
  final _uuid = const Uuid();

  List<Account> get accounts => List.unmodifiable(_accounts);
  List<Transaction> get transactions => List.unmodifiable(_transactions);

  /// Сумма по валюте (валюты не пересекаются)
  double totalByCurrency(AppCurrency currency) {
    return _accounts
        .where((a) => a.currency == currency)
        .fold(0.0, (sum, a) => sum + a.balance);
  }

  Map<AppCurrency, double> get totalsByCurrency {
    final map = <AppCurrency, double>{};
    for (final c in AppCurrency.values) {
      map[c] = totalByCurrency(c);
    }
    return map;
  }

  Account addAccount({
    required String name,
    required AccountType type,
    required AppCurrency currency,
    double initialBalance = 0.0,
  }) {
    final account = Account(
      id: _uuid.v4(),
      name: name,
      type: type,
      currency: currency,
      balance: initialBalance,
    );
    _accounts.add(account);
    notifyListeners();
    return account;
  }

  /// Добавить транзакцию и автоматически пересчитать баланс счёта
  Transaction addTransaction({
    required String accountId,
    required TransactionType type,
    required double amount,
    required AppCurrency currency,
    required String category,
    String? note,
    DateTime? date,
  }) {
    final account = _accounts.firstWhere((a) => a.id == accountId);
    if (account.currency != currency) {
      throw ArgumentError('Валюта транзакции должна совпадать с валютой счёта');
    }

    final tx = Transaction(
      id: _uuid.v4(),
      accountId: accountId,
      type: type,
      amount: amount,
      currency: currency,
      category: category,
      note: note,
      date: date ?? DateTime.now(),
    );

    _transactions.add(tx);

    // Автоматический пересчёт
    if (type == TransactionType.income) {
      account.balance += amount;
    } else {
      account.balance -= amount;
    }

    notifyListeners();
    return tx;
  }

  /// Обновить сумму транзакции с пересчётом
  void updateTransactionAmount(String transactionId, double newAmount) {
    final index = _transactions.indexWhere((t) => t.id == transactionId);
    if (index == -1) return;

    final old = _transactions[index];
    final account = _accounts.firstWhere((a) => a.id == old.accountId);

    // Откатить старое влияние
    if (old.type == TransactionType.income) {
      account.balance -= old.amount;
    } else {
      account.balance += old.amount;
    }

    // Применить новое
    if (old.type == TransactionType.income) {
      account.balance += newAmount;
    } else {
      account.balance -= newAmount;
    }

    _transactions[index] = Transaction(
      id: old.id,
      accountId: old.accountId,
      type: old.type,
      amount: newAmount,
      currency: old.currency,
      category: old.category,
      note: old.note,
      date: old.date,
    );

    notifyListeners();
  }

  List<Transaction> transactionsByCurrency(AppCurrency currency) {
    return _transactions.where((t) => t.currency == currency).toList();
  }

  double incomeByCurrency(AppCurrency currency, {DateTime? from, DateTime? to}) {
    return _transactions
        .where((t) =>
            t.currency == currency &&
            t.type == TransactionType.income &&
            (from == null || !t.date.isBefore(from)) &&
            (to == null || !t.date.isAfter(to)))
        .fold(0.0, (s, t) => s + t.amount);
  }

  double expenseByCurrency(AppCurrency currency, {DateTime? from, DateTime? to}) {
    return _transactions
        .where((t) =>
            t.currency == currency &&
            t.type == TransactionType.expense &&
            (from == null || !t.date.isBefore(from)) &&
            (to == null || !t.date.isAfter(to)))
        .fold(0.0, (s, t) => s + t.amount);
  }
}
