import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:permission_handler/permission_handler.dart';

/// Service for local push notifications (works offline, no Firebase needed)
class NotificationService {
  static final FlutterLocalNotificationsPlugin _plugin =
      FlutterLocalNotificationsPlugin();
  static bool _initialized = false;

  static Future<void> init() async {
    if (_initialized) return;
    const androidInit = AndroidInitializationSettings('@mipmap/ic_launcher');
    const iosInit = DarwinInitializationSettings(
      requestAlertPermission: true,
      requestBadgePermission: true,
      requestSoundPermission: true,
    );
    const settings = InitializationSettings(
      android: androidInit,
      iOS: iosInit,
    );
    await _plugin.initialize(settings);

    // Request runtime permissions on Android 13+
    final androidImpl = _plugin.resolvePlatformSpecificImplementation<
        AndroidFlutterLocalNotificationsPlugin>();
    await androidImpl?.requestNotificationsPermission();
    await Permission.notification.request();

    _initialized = true;
  }

  /// Show an instant notification
  static Future<void> showImmediate({
    required int id,
    required String title,
    required String body,
    String channelId = 'safepulse',
    String channelName = 'SafePulse Reminders',
    Importance importance = Importance.high,
  }) async {
    if (!_initialized) await init();
    final androidDetails = AndroidNotificationDetails(
      channelId,
      channelName,
      channelDescription: 'SafePulse check-in reminders and emergency alerts',
      importance: importance,
      priority: Priority.high,
      ticker: title,
      icon: '@mipmap/ic_launcher',
    );
    final iosDetails = DarwinNotificationDetails(
      presentAlert: true,
      presentBadge: true,
      presentSound: true,
    );
    await _plugin.show(
      id,
      title,
      body,
      NotificationDetails(android: androidDetails, iOS: iosDetails),
    );
  }

  /// Show 24-hour reminder ("Time to check in")
  static Future<void> show24HourReminder() => showImmediate(
        id: 24001,
        title: '⏰ Time for SafePulse Check-in',
        body: 'It has been 24 hours. Tap "I\'m Okay" in the app to confirm you\'re safe.',
      );

  /// Show 48-hour critical alert (about to notify emergency contact)
  static Future<void> show48HourAlert() => showImmediate(
        id: 48001,
        title: '⚠️ SafePulse Emergency Alert Triggered',
        body: 'You missed your check-in for 48 hours. Your emergency contact has been notified.',
        channelId: 'safepulse_critical',
        channelName: 'SafePulse Critical Alerts',
        importance: Importance.max,
      );

  /// Cancel all notifications
  static Future<void> cancelAll() async {
    if (!_initialized) await init();
    await _plugin.cancelAll();
  }
}
