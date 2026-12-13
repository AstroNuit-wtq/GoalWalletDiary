# GoalWalletDiary — Flutter App

Кроссплатформенное приложение (Android + iOS) на Flutter.

## Запуск

```bash
flutter pub get
flutter run
```

## Что уже реализовано

- ✅ Светлая / тёмная тема с мятно-зелёным акцентом (`#4ECDC4`)
- ✅ 100 глобальных целей (можно активировать)
- ✅ Кошелёк: счета (банки/наличные), доходы и траты
- ✅ 3 валюты (RUB, USD, EUR) — полностью изолированы
- ✅ Автоматический пересчёт балансов при любом изменении суммы
- ✅ Реальные графики (Pie, Bar, Line) через `fl_chart`, цвет меняется от показателей
- ✅ **Назойливые уведомления** в стиле Duolingo (утро / день / вечер / ночь)
- ✅ **Мотивирующие анимации** (celebration, streak, progress, nudge)
- ✅ **Home Screen виджеты** (балансы + продуктивность + стрик) через `home_widget`
- ✅ Иконка сгенерирована (мятно-зелёный росток + кошелёк)
- ✅ ChangeNotifier + Provider для реактивности

## Структура

```
lib/
  main.dart
  theme/app_theme.dart
  models/          # Currency, Account, Transaction, Goal
  data/global_goals.dart   # 100 целей
  services/
    finance_service.dart
    goal_service.dart
    notification_service.dart   # Duolingo-style nags
    widget_service.dart
  screens/
    home_screen.dart
    goals_screen.dart
    wallet_screen.dart
    analytics_screen.dart
  widgets/
    motivation_animation.dart
```

## Как тестировать уведомления

На главном экране есть кнопка колокольчика — мгновенно отправляет назойливое сообщение.
Ежедневные напоминания ставятся автоматически при запуске (9:00, 14:00, 20:00, 22:30).

## Виджеты и иконка

См. `assets/README.md` — инструкции по настройке Android/iOS виджетов и `flutter_launcher_icons`.

## Следующие шаги (можно доработать)

- Speech-to-Text (диктовка) — зависимость уже есть
- Lottie-анимации (положи JSON в assets/animations/)
- Локальное хранение (SharedPreferences / Hive)
- Полная настройка native виджетов в AndroidManifest и Xcode
