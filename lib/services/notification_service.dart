import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:timezone/timezone.dart' as tz;
import 'package:timezone/data/latest.dart' as tz_data;

/// Назойливые мотивирующие уведомления в стиле Duolingo
class NotificationService {
  static final NotificationService _instance = NotificationService._();
  factory NotificationService() => _instance;
  NotificationService._();

  final FlutterLocalNotificationsPlugin _plugin = FlutterLocalNotificationsPlugin();

  static const _channelId = 'goal_wallet_motivation';
  static const _channelName = 'Мотивация GoalWallet';

  final List<String> _nagMessages = [
    'Эй! Твои цели скучают по тебе 🥺',
    'Ты сегодня ещё ничего не сделал для своих целей. Серьёзно?',
    'Стрик под угрозой! Зайди и отметь прогресс 🔥',
    'Даже 5 минут — это уже победа. Начни сейчас!',
    'Твои будущие «я» будут благодарны. Открой приложение!',
    'Не сдавайся! Маленький шаг сегодня = большой результат завтра',
    'Duolingo бы уже напомнил. А мы напомнили мягче… но всё равно напоминаем 😏',
    'Баланс растёт, когда ты действуешь. Проверь кошелёк и цели!',
    'Продуктивность зовёт. Открой GoalWallet прямо сейчас!',
    'Ты обещал себе. Мы просто проверяем, держишь ли ты слово 👀',
    'Один шаг. Прямо сейчас. Не откладывай.',
    'Твои цели не выполнят себя сами. Пора действовать!',
  ];

  Future<void> init() async {
    tz_data.initializeTimeZones();

    const android = AndroidInitializationSettings('@mipmap/ic_launcher');
    const ios = DarwinInitializationSettings(
      requestAlertPermission: true,
      requestBadgePermission: true,
      requestSoundPermission: true,
    );

    await _plugin.initialize(
      const InitializationSettings(android: android, iOS: ios),
    );

    // Android channel
    const channel = AndroidNotificationChannel(
      _channelId,
      _channelName,
      description: 'Мотивирующие и назойливые напоминания о целях',
      importance: Importance.high,
      playSound: true,
      enableVibration: true,
    );

    await _plugin
        .resolvePlatformSpecificImplementation<AndroidFlutterLocalNotificationsPlugin>()
        ?.createNotificationChannel(channel);
  }

  Future<void> requestPermissions() async {
    await _plugin
        .resolvePlatformSpecificImplementation<IOSFlutterLocalNotificationsPlugin>()
        ?.requestPermissions(alert: true, badge: true, sound: true);

    await _plugin
        .resolvePlatformSpecificImplementation<AndroidFlutterLocalNotificationsPlugin>()
        ?.requestNotificationsPermission();
  }

  String _randomMessage() {
    _nagMessages.shuffle();
    return _nagMessages.first;
  }

  /// Мгновенное назойливое уведомление
  Future<void> showNag({String? customMessage}) async {
    final message = customMessage ?? _randomMessage();

    const androidDetails = AndroidNotificationDetails(
      _channelId,
      _channelName,
      channelDescription: 'Мотивирующие напоминания',
      importance: Importance.high,
      priority: Priority.high,
      playSound: true,
      enableVibration: true,
      styleInformation: BigTextStyleInformation(''),
    );

    const iosDetails = DarwinNotificationDetails(
      presentAlert: true,
      presentBadge: true,
      presentSound: true,
    );

    await _plugin.show(
      DateTime.now().millisecondsSinceEpoch % 100000,
      'GoalWallet 🌱',
      message,
      const NotificationDetails(android: androidDetails, iOS: iosDetails),
    );
  }

  /// Запланировать ежедневные назойливые напоминания (утро + вечер)
  Future<void> scheduleDailyNags() async {
    await _plugin.cancelAll();

    // Утро 9:00
    await _scheduleAt(
      id: 1,
      hour: 9,
      minute: 0,
      message: 'Доброе утро! Пора проверить цели и баланс 💪',
    );

    // День 14:00
    await _scheduleAt(
      id: 2,
      hour: 14,
      minute: 0,
      message: 'Середина дня. Ты уже что-то сделал для своих целей?',
    );

    // Вечер 20:00
    await _scheduleAt(
      id: 3,
      hour: 20,
      minute: 0,
      message: 'Вечер. Отметь прогресс, иначе стрик сгорит 🔥',
    );

    // Поздний вечер 22:30 — самый назойливый
    await _scheduleAt(
      id: 4,
      hour: 22,
      minute: 30,
      message: 'Последний шанс сегодня! Зайди и сделай хотя бы один шаг.',
    );
  }

  Future<void> _scheduleAt({
    required int id,
    required int hour,
    required int minute,
    required String message,
  }) async {
    final now = tz.TZDateTime.now(tz.local);
    var scheduled = tz.TZDateTime(tz.local, now.year, now.month, now.day, hour, minute);
    if (scheduled.isBefore(now)) {
      scheduled = scheduled.add(const Duration(days: 1));
    }

    await _plugin.zonedSchedule(
      id,
      'GoalWallet 🌱',
      message,
      scheduled,
      const NotificationDetails(
        android: AndroidNotificationDetails(
          _channelId,
          _channelName,
          importance: Importance.high,
          priority: Priority.high,
        ),
        iOS: DarwinNotificationDetails(),
      ),
      androidScheduleMode: AndroidScheduleMode.exactAllowWhileIdle,
      uiLocalNotificationDateInterpretation: UILocalNotificationDateInterpretation.absoluteTime,
      matchDateTimeComponents: DateTimeComponents.time,
    );
  }

  /// Поздравление при достижении прогресса
  Future<void> showCelebration(String goalTitle) async {
    await showNag(customMessage: 'Ура! Прогресс по «$goalTitle»! Так держать 🎉');
  }

  /// Предупреждение о риске потери стрика
  Future<void> showStreakWarning(int days) async {
    await showNag(
      customMessage: 'Стрик $days дней под угрозой! Не дай ему сгореть 😱',
    );
  }
}
