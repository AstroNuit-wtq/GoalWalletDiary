# GoalWalletDiary — Flutter App

Кроссплатформенное приложение (Android + iOS) на Flutter.

## Запуск

```bash
flutter pub get
flutter run
```

## Структура

- `lib/main.dart` — точка входа
- `lib/theme/` — светлая и тёмная темы (мятно-зелёный)
- `lib/models/` — Goal, Transaction, Account, Currency и др.
- `lib/data/` — 100 глобальных целей + sample data
- `lib/screens/` — Home, Goals, Wallet, Analytics, Settings
- `lib/widgets/` — графики, анимации, карточки
- `lib/services/` — Speech-to-Text, Notifications, Storage
- `lib/providers/` — Riverpod / Provider state management

## Фичи реализованы в scaffold

- Темы (light/dark) с mint green
- 100 глобальных целей
- Модели финансов с 3 валютами (RUB/USD/EUR)
- Автоматический пересчёт балансов
- Заготовки реальных графиков (fl_chart)
- Speech-to-Text заготовка
- Структура уведомлений и анимаций

## Зависимости

См. `pubspec.yaml`
