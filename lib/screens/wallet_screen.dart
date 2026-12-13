import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../services/finance_service.dart';
import '../models/account.dart';
import '../models/currency.dart';
import '../models/transaction.dart';
import '../theme/app_theme.dart';

class WalletScreen extends StatefulWidget {
  const WalletScreen({super.key});

  @override
  State<WalletScreen> createState() => _WalletScreenState();
}

class _WalletScreenState extends State<WalletScreen> {
  @override
  Widget build(BuildContext context) {
    final finance = context.watch<FinanceService>();

    return Scaffold(
      appBar: AppBar(title: const Text('Кошелёк')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // Totals by currency
          Text('Итого по валютам', style: Theme.of(context).textTheme.titleLarge),
          const SizedBox(height: 8),
          ...AppCurrency.values.map((c) {
            final total = finance.totalByCurrency(c);
            return Card(
              child: ListTile(
                leading: Text(c.symbol, style: const TextStyle(fontSize: 24)),
                title: Text(c.nameRu),
                trailing: Text(
                  total.toStringAsFixed(2),
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 18,
                    color: total >= 0 ? AppColors.success : AppColors.error,
                  ),
                ),
              ),
            );
          }),
          const SizedBox(height: 24),

          // Accounts
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('Счета', style: Theme.of(context).textTheme.titleLarge),
              TextButton.icon(
                onPressed: () => _showAddAccount(context, finance),
                icon: const Icon(Icons.add),
                label: const Text('Добавить'),
              ),
            ],
          ),
          if (finance.accounts.isEmpty)
            const Padding(
              padding: EdgeInsets.all(24),
              child: Center(child: Text('Нет счетов. Добавь первый!')),
            )
          else
            ...finance.accounts.map((a) => Card(
                  child: ListTile(
                    title: Text(a.name),
                    subtitle: Text('${a.type.name} • ${a.currency.code}'),
                    trailing: Text(
                      '${a.balance.toStringAsFixed(2)} ${a.currency.symbol}',
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                    onTap: () => _showAddTransaction(context, finance, a),
                  ),
                )),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {
          if (finance.accounts.isEmpty) {
            _showAddAccount(context, finance);
          } else {
            _showAddTransaction(context, finance, finance.accounts.first);
          }
        },
        icon: const Icon(Icons.add),
        label: const Text('Транзакция'),
      ),
    );
  }

  void _showAddAccount(BuildContext context, FinanceService finance) {
    final nameCtrl = TextEditingController();
    AppCurrency currency = AppCurrency.rub;
    AccountType type = AccountType.cash;

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (ctx) => Padding(
        padding: EdgeInsets.only(
          left: 16,
          right: 16,
          top: 16,
          bottom: MediaQuery.of(ctx).viewInsets.bottom + 16,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text('Новый счёт', style: Theme.of(context).textTheme.titleLarge),
            const SizedBox(height: 16),
            TextField(
              controller: nameCtrl,
              decoration: const InputDecoration(labelText: 'Название (Банк / Наличные)'),
            ),
            const SizedBox(height: 12),
            DropdownButtonFormField<AppCurrency>(
              value: currency,
              items: AppCurrency.values
                  .map((c) => DropdownMenuItem(value: c, child: Text(c.nameRu)))
                  .toList(),
              onChanged: (v) => currency = v!,
              decoration: const InputDecoration(labelText: 'Валюта'),
            ),
            const SizedBox(height: 12),
            DropdownButtonFormField<AccountType>(
              value: type,
              items: AccountType.values
                  .map((t) => DropdownMenuItem(value: t, child: Text(t.name)))
                  .toList(),
              onChanged: (v) => type = v!,
              decoration: const InputDecoration(labelText: 'Тип'),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                if (nameCtrl.text.isNotEmpty) {
                  finance.addAccount(
                    name: nameCtrl.text,
                    type: type,
                    currency: currency,
                  );
                  Navigator.pop(ctx);
                  setState(() {});
                }
              },
              child: const Text('Создать'),
            ),
          ],
        ),
      ),
    );
  }

  void _showAddTransaction(BuildContext context, FinanceService finance, Account account) {
    final amountCtrl = TextEditingController();
    final categoryCtrl = TextEditingController(text: 'Общее');
    TransactionType type = TransactionType.expense;

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (ctx) => Padding(
        padding: EdgeInsets.only(
          left: 16,
          right: 16,
          top: 16,
          bottom: MediaQuery.of(ctx).viewInsets.bottom + 16,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text('Транзакция • ${account.name}', style: Theme.of(context).textTheme.titleLarge),
            const SizedBox(height: 16),
            SegmentedButton<TransactionType>(
              segments: const [
                ButtonSegment(value: TransactionType.income, label: Text('Доход'), icon: Icon(Icons.arrow_downward)),
                ButtonSegment(value: TransactionType.expense, label: Text('Трата'), icon: Icon(Icons.arrow_upward)),
              ],
              selected: {type},
              onSelectionChanged: (s) => setState(() => type = s.first),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: amountCtrl,
              keyboardType: const TextInputType.numberWithOptions(decimal: true),
              decoration: InputDecoration(
                labelText: 'Сумма (${account.currency.symbol})',
              ),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: categoryCtrl,
              decoration: const InputDecoration(labelText: 'Категория'),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                final amount = double.tryParse(amountCtrl.text.replaceAll(',', '.'));
                if (amount != null && amount > 0) {
                  finance.addTransaction(
                    accountId: account.id,
                    type: type,
                    amount: amount,
                    currency: account.currency,
                    category: categoryCtrl.text,
                  );
                  Navigator.pop(ctx);
                  setState(() {});
                }
              },
              child: const Text('Добавить'),
            ),
          ],
        ),
      ),
    );
  }
}
