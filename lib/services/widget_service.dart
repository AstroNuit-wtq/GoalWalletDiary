import 'package:home_widget/home_widget.dart';
import '../models/currency.dart';

/// Обновление Home Screen виджетов
class WidgetService {
  static const _appGroupId = 'group.com.goalwallet.diary'; // iOS App Group
  static const _androidName = 'GoalWalletWidgetProvider';

  static Future<void> init() async {
    await HomeWidget.setAppGroupId(_appGroupId);
  }

  /// Обновить данные виджета (балансы + продуктивность)
  static Future<void> update({
    required Map<AppCurrency, double> balances,
    required double productivity,
    required int activeGoalsCount,
    required int currentStreak,
  }) async {
    await HomeWidget.saveWidgetData<String>('rub_balance', balances[AppCurrency.rub]?.toStringAsFixed(0) ?? '0');
    await HomeWidget.saveWidgetData<String>('usd_balance', balances[AppCurrency.usd]?.toStringAsFixed(0) ?? '0');
    await HomeWidget.saveWidgetData<String>('eur_balance', balances[AppCurrency.eur]?.toStringAsFixed(0) ?? '0');

    await HomeWidget.saveWidgetData<double>('productivity', productivity);
    await HomeWidget.saveWidgetData<int>('active_goals', activeGoalsCount);
    await HomeWidget.saveWidgetData<int>('streak', currentStreak);

    await HomeWidget.updateWidget(
      name: _androidName,
      androidName: _androidName,
      iOSName: 'GoalWalletWidget',
    );
  }

  /// Быстрое обновление только продуктивности
  static Future<void> updateProductivity(double value) async {
    await HomeWidget.saveWidgetData<double>('productivity', value);
    await HomeWidget.updateWidget(
      name: _androidName,
      androidName: _androidName,
      iOSName: 'GoalWalletWidget',
    );
  }
}
