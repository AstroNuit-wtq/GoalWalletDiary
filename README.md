# GoalWalletDiary — Native iOS (SwiftUI)

Нативное iOS-приложение на SwiftUI + Swift Charts.

## Структура (Xcode project)

Рекомендуется создать новый Xcode project «GoalWalletDiary» и добавить файлы из этой ветки.

- `App/` — точка входа, Theme
- `Models/` — Goal, Account, Transaction, Currency
- `Data/` — GlobalGoals (100 целей)
- `Views/` — Home, Goals, Wallet, Analytics
- `Services/` — FinanceService, GoalService, SpeechRecognizer
- `Widgets/` — Widget Extension

## Цвета

Mint Green: `#4ECDC4` / `#98D8C8`

Light background: `#F7F9F9`
Dark: `#1A1A2E`

## Фичи

- 100 глобальных целей
- 3 валюты (RUB, USD, EUR) — изолированные
- Автоматический пересчёт балансов
- Swift Charts (все основные типы)
- Speech-to-Text (SFSpeechRecognizer)
- Local Notifications (мотивирующие)
- Home Screen Widgets
- Light / Dark theme

## Запуск

Открой проект в Xcode 15+ и запусти на симуляторе или устройстве.
