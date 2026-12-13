import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../services/goal_service.dart';
import '../services/finance_service.dart';
import '../services/notification_service.dart';
import '../services/widget_service.dart';
import '../theme/app_theme.dart';
import '../models/currency.dart';
import '../widgets/motivation_animation.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  Future<void> _refreshWidget(BuildContext context) async {
    final goals = context.read<GoalService>();
    final finance = context.read<FinanceService>();
    await WidgetService.update(
      balances: finance.totalsByCurrency,
      productivity: goals.overallProductivity,
      activeGoalsCount: goals.activeGoals.length,
      currentStreak: goals.maxCurrentStreak,
    );
  }

  @override
  Widget build(BuildContext context) {
    final goals = context.watch<GoalService>();
    final finance = context.watch<FinanceService>();
    final productivity = goals.overallProductivity;

    // Обновляем виджет при каждом билде (в реальном приложении — по событиям)
    WidgetsBinding.instance.addPostFrameCallback((_) => _refreshWidget(context));

    return Scaffold(
      appBar: AppBar(
        title: const Text('GoalWallet Diary'),
        actions: [
          IconButton(
            icon: const Icon(Icons.notifications_active),
            tooltip: 'Тест назойливого уведомления',
            onPressed: () {
              NotificationService().showNag();
              showMotivationOverlay(
                context,
                type: MotivationType.nudge,
                message: 'Назойливое напоминание отправлено! 😏',
              );
            },
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // Motivation card
          Card(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Привет! 🌱',
                    style: Theme.of(context).textTheme.headlineSmall,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    productivity > 0.7
                        ? 'Отличный прогресс! Продолжай в том же духе!'
                        : productivity > 0.3
                            ? 'Ты на правильном пути. Не сдавайся!'
                            : 'Время действовать! Выбери цель и начни сегодня.',
                    style: Theme.of(context).textTheme.bodyLarge,
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),

          // Productivity indicator
          Card(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                children: [
                  Text('Продуктивность', style: Theme.of(context).textTheme.titleMedium),
                  const SizedBox(height: 12),
                  SizedBox(
                    height: 120,
                    width: 120,
                    child: Stack(
                      alignment: Alignment.center,
                      children: [
                        CircularProgressIndicator(
                          value: productivity,
                          strokeWidth: 12,
                          backgroundColor: Colors.grey.withOpacity(0.2),
                          color: AppTheme.indicatorColor(productivity),
                        ),
                        Text(
                          '${(productivity * 100).toInt()}%',
                          style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                                color: AppTheme.indicatorColor(productivity),
                                fontWeight: FontWeight.bold,
                              ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text('${goals.activeGoals.length} активных целей • Стрик: ${goals.maxCurrentStreak}'),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),

          // Quick balances
          Text('Балансы', style: Theme.of(context).textTheme.titleLarge),
          const SizedBox(height: 8),
          ...AppCurrency.values.map((c) {
            final total = finance.totalByCurrency(c);
            return Card(
              child: ListTile(
                leading: CircleAvatar(
                  backgroundColor: AppColors.mint.withOpacity(0.2),
                  child: Text(c.symbol, style: const TextStyle(fontSize: 18)),
                ),
                title: Text(c.nameRu),
                trailing: Text(
                  '${total.toStringAsFixed(2)} ${c.symbol}',
                  style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                ),
              ),
            );
          }),
        ],
      ),
    );
  }
}
