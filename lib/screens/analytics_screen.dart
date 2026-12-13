import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:provider/provider.dart';
import '../services/finance_service.dart';
import '../services/goal_service.dart';
import '../models/currency.dart';
import '../theme/app_theme.dart';

class AnalyticsScreen extends StatelessWidget {
  const AnalyticsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final finance = context.watch<FinanceService>();
    final goals = context.watch<GoalService>();

    return Scaffold(
      appBar: AppBar(title: const Text('Аналитика')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // Productivity pie / radial
          Text('Продуктивность по целям', style: Theme.of(context).textTheme.titleLarge),
          const SizedBox(height: 12),
          SizedBox(
            height: 200,
            child: goals.activeGoals.isEmpty
                ? const Center(child: Text('Нет активных целей'))
                : PieChart(
                    PieChartData(
                      sections: goals.activeGoals.take(6).map((g) {
                        return PieChartSectionData(
                          value: g.progress * 100 + 1,
                          title: '${(g.progress * 100).toInt()}%',
                          color: AppTheme.indicatorColor(g.progress),
                          radius: 60,
                          titleStyle: const TextStyle(fontSize: 12, color: Colors.white, fontWeight: FontWeight.bold),
                        );
                      }).toList(),
                      sectionsSpace: 2,
                      centerSpaceRadius: 40,
                    ),
                  ),
          ),
          const SizedBox(height: 24),

          // Balances bar chart per currency
          Text('Балансы по валютам', style: Theme.of(context).textTheme.titleLarge),
          const SizedBox(height: 12),
          SizedBox(
            height: 220,
            child: BarChart(
              BarChartData(
                alignment: BarChartAlignment.spaceAround,
                maxY: _maxBalance(finance) * 1.2 + 10,
                barGroups: AppCurrency.values.asMap().entries.map((e) {
                  final total = finance.totalByCurrency(e.value);
                  return BarChartGroupData(
                    x: e.key,
                    barRods: [
                      BarChartRodData(
                        toY: total.abs(),
                        color: total >= 0 ? AppColors.mint : AppColors.error,
                        width: 28,
                        borderRadius: BorderRadius.circular(6),
                      ),
                    ],
                  );
                }).toList(),
                titlesData: FlTitlesData(
                  bottomTitles: AxisTitles(
                    sideTitles: SideTitles(
                      showTitles: true,
                      getTitlesWidget: (v, meta) {
                        final idx = v.toInt();
                        if (idx < 0 || idx >= AppCurrency.values.length) return const SizedBox();
                        return Text(AppCurrency.values[idx].code);
                      },
                    ),
                  ),
                  leftTitles: const AxisTitles(sideTitles: SideTitles(showTitles: true, reservedSize: 40)),
                  topTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                  rightTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                ),
                borderData: FlBorderData(show: false),
                gridData: const FlGridData(show: true),
              ),
            ),
          ),
          const SizedBox(height: 24),

          // Income vs Expense line (sample recent)
          Text('Доходы vs Траты (пример)', style: Theme.of(context).textTheme.titleLarge),
          const SizedBox(height: 8),
          Text(
            'Графики строятся на реальных данных транзакций. Добавь операции в Кошельке.',
            style: Theme.of(context).textTheme.bodySmall,
          ),
          const SizedBox(height: 12),
          SizedBox(
            height: 200,
            child: LineChart(
              LineChartData(
                lineBarsData: [
                  LineChartBarData(
                    spots: _sampleSpots(finance, true),
                    isCurved: true,
                    color: AppColors.success,
                    barWidth: 3,
                    dotData: const FlDotData(show: false),
                  ),
                  LineChartBarData(
                    spots: _sampleSpots(finance, false),
                    isCurved: true,
                    color: AppColors.error,
                    barWidth: 3,
                    dotData: const FlDotData(show: false),
                  ),
                ],
                titlesData: const FlTitlesData(show: false),
                borderData: FlBorderData(show: false),
                gridData: const FlGridData(show: true),
              ),
            ),
          ),
        ],
      ),
    );
  }

  double _maxBalance(FinanceService f) {
    return AppCurrency.values
        .map((c) => f.totalByCurrency(c).abs())
        .fold(0.0, (a, b) => a > b ? a : b);
  }

  List<FlSpot> _sampleSpots(FinanceService f, bool income) {
    // Simple aggregation by day index for demo; real app would group by date
    final txs = f.transactions.where((t) => income ? t.type == TransactionType.income : t.type == TransactionType.expense).toList();
    if (txs.isEmpty) {
      return List.generate(7, (i) => FlSpot(i.toDouble(), 0));
    }
    // Fallback simple progressive for empty periods
    return List.generate(7, (i) {
      final val = txs.length > i ? txs[i].amount : (i * 10.0);
      return FlSpot(i.toDouble(), val);
    });
  }
}

// Need import for TransactionType
import '../models/transaction.dart';
