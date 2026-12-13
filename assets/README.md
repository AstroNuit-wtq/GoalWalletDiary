# Assets

## Иконка приложения

Сгенерированная мятно-зелёная иконка (leaf + wallet) доступна в артефактах генерации.

Рекомендуется использовать пакет `flutter_launcher_icons`:

```yaml
dev_dependencies:
  flutter_launcher_icons: ^0.14.1

flutter_launcher_icons:
  android: true
  ios: true
  image_path: "assets/icons/app_icon.png"
  adaptive_icon_background: "#4ECDC4"
  adaptive_icon_foreground: "assets/icons/app_icon.png"
```

## Анимации (Lottie)

Положи JSON-файлы Lottie в `assets/animations/`:
- `celebration.json`
- `streak_fire.json`
- `nudge.json`

Можно взять бесплатные с LottieFiles (поиск: success, fire, notification).

## Виджеты

### Android
Создай `android/app/src/main/kotlin/.../GoalWalletWidgetProvider.kt` и layout в `res/layout/`.

### iOS
Добавь Widget Extension target в Xcode с именем `GoalWalletWidget`.

Данные передаются через `home_widget` пакет (см. `lib/services/widget_service.dart`).
