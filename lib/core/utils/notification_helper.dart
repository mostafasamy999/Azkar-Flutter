import 'dart:io';

import 'package:device_info_plus/device_info_plus.dart';
import 'package:flutter/material.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:timezone/timezone.dart' as tz;
import 'package:timezone/data/latest_all.dart' as tz_all;

import '../../features/ziker/domain/entities/Setting.dart';

class NotificationHelper {
  static late final FlutterLocalNotificationsPlugin _notification;

  // Static getter to access the _notification instance
  static FlutterLocalNotificationsPlugin getNotificationInstance() {
    return _notification;
  }

  static Future<void> requestPermissions() async {
    try {
      if (Platform.isAndroid) {
        // Check Android version
        final androidInfo = await DeviceInfoPlugin().androidInfo;
        final sdkInt = androidInfo.version.sdkInt;

        if (sdkInt >= 33) {
          // Android 13 or higher
          // Request notification permission using the new API
          final status = await Permission.notification.status;

          if (status.isDenied) {
            final newStatus = await Permission.notification.request();
            debugPrint('Android 13+ Permission Status: ${newStatus.isGranted}');
          }
        } else {
          // For Android 12 and below
          final status = await Permission.notification.status;

          if (status.isDenied) {
            final newStatus = await Permission.notification.request();
            debugPrint('Android Permission Status: ${newStatus.isGranted}');
          }
        }
      } else if (Platform.isIOS) {
        // For iOS
        final bool? iosGranted = await _notification
            .resolvePlatformSpecificImplementation<
                IOSFlutterLocalNotificationsPlugin>()
            ?.requestPermissions(
              alert: true,
              badge: true,
              sound: true,
            );
        debugPrint('iOS Permission Status: $iosGranted');
      }
    } catch (e) {
      debugPrint('Permission Request Error: $e');
    }
  }

  static init() {
    _notification = FlutterLocalNotificationsPlugin();

    // Create the notification channel explicitly
    const AndroidNotificationChannel channel = AndroidNotificationChannel(
      'scheduled_channel',
      'Scheduled Notifications',
      importance: Importance.max,
      playSound: true,
      enableVibration: true,
    );

    // Register the channel with the system
    final FlutterLocalNotificationsPlugin flutterLocalNotificationsPlugin =
        FlutterLocalNotificationsPlugin();
    flutterLocalNotificationsPlugin
        .resolvePlatformSpecificImplementation<
            AndroidFlutterLocalNotificationsPlugin>()
        ?.createNotificationChannel(channel);

    _notification.initialize(
        const InitializationSettings(
            android: AndroidInitializationSettings('@mipmap/ic_launcher'),
            iOS: DarwinInitializationSettings()),
        onDidReceiveNotificationResponse:
            (NotificationResponse response) async {
      final payload = response.payload;
      if (payload != null) {}
    });

    tz_all.initializeTimeZones();
    final String timeZoneName = tz.local.name;
    print('timeZoneName: $timeZoneName');
  }

  static NotificationDetails _notificationDetails() {
    var androidDetail = const AndroidNotificationDetails(
        'scheduled_channel','Scheduled Notifications',
        // description: 'Channel for scheduled notifications',
        importance: Importance.max,
        priority: Priority.high,
        playSound: true,
        enableVibration: true);
    var iosDetail = const DarwinNotificationDetails(
      presentSound: true,
      presentAlert: true,
      presentBadge: true,
    );
    return NotificationDetails(android: androidDetail, iOS: iosDetail);
  }

  static tz.TZDateTime _createScheduleTime(DateTime selectedTime) {
    final now = DateTime.now();
    final scheduleDate = DateTime(
      now.year,
      now.month,
      now.day,
      selectedTime.hour,
      selectedTime.minute,
    );

    // If time has already passed today, schedule for tomorrow
    final scheduleDateTime = scheduleDate.isBefore(now)
        ? scheduleDate.add(const Duration(days: 1))
        : scheduleDate;

    debugPrint('Creating schedule time:');
    debugPrint('Now: ${now.toString()}');
    debugPrint('Initial date: ${scheduleDate.toString()}');
    debugPrint('Final date: ${scheduleDateTime.toString()}');

    return tz.TZDateTime.from(scheduleDateTime, tz.local);
  }

  static Future<void> scheduledDailyNotification(
      {required int id,
      required String title,
      required String body,
      required DateTime selectedTime}) async {
    final tz.TZDateTime zonedTime = _createScheduleTime(selectedTime);

    debugPrint('Scheduling notification #$id:');
    debugPrint('Title: $title');
    debugPrint('Body: $body');
    debugPrint('Zoned time: ${zonedTime.toString()}');

    try {
      await _notification.zonedSchedule(
        id,
        title,
        body,
        zonedTime,
        _notificationDetails(),
        // androidAllowWhileIdle: true,
        payload: body,
        androidScheduleMode: AndroidScheduleMode.exact,
        uiLocalNotificationDateInterpretation:
            UILocalNotificationDateInterpretation.wallClockTime,
        matchDateTimeComponents: DateTimeComponents.time,
      );
      debugPrint('Notification #$id scheduled successfully');
    } catch (e) {
      debugPrint('Error scheduling notification #$id: $e');
    }
  }

  static void pushNotification(Setting setting) {
    DateTime now = DateTime.now();
    _setTimeNotification(
        id: 1, time: setting.walkUp, turnOn: setting.isWalkUp, now: now);
    _setTimeNotification(
        id: 2, time: setting.sleep, turnOn: setting.isSleep, now: now);
    _setTimeNotification(
        id: 3, time: setting.morning, turnOn: setting.isMorning, now: now);
    _setTimeNotification(
        id: 4, time: setting.evening, turnOn: setting.isEvening, now: now);
    _setTimeNotification(
        id: 5, time: setting.fager, turnOn: setting.isFager, now: now);
    _setTimeNotification(
        id: 6, time: setting.duher, turnOn: setting.isDuher, now: now);
    _setTimeNotification(
        id: 7, time: setting.aser, turnOn: setting.isAser, now: now);
    _setTimeNotification(
        id: 8, time: setting.magrep, turnOn: setting.isMagrep, now: now);
    _setTimeNotification(
        id: 9, time: setting.isha, turnOn: setting.isIsha, now: now);
  }

  static void _setTimeNotification(
      {required int id,
      required TimeOfDay time,
      required bool turnOn,
      required now}) {
    if (turnOn) {
      scheduledDailyNotification(
          id: id,
          title: "صحيح الأذكار",
          body: _body(id: id),
          selectedTime: _selectedTime(time, now));
    } else {
      cancelNotification(id);
    }
  }

  static DateTime _selectedTime(TimeOfDay time, DateTime now) {
    return DateTime(now.year, now.month, now.day, time.hour, time.minute);
  }

  static String _body({required int id}) {
    if (id == 1)
      return "أذكار الإستيقاظ";
    else if (id == 2)
      return 'أذكار النوم';
    else if (id == 3)
      return 'أذكار الصباح';
    else if (id == 4)
      return 'أذكار المساء';

    return 'أذكار دبر الصلوات';

    // else if (id == 5)
    //   return 'أذكار دبر صلاة الفجر';
    // else if (id == 6)
    //   return 'أذكار دبر صلاة الظهر';
    // else if (id == 7)
    //   return 'أذكار دبر صلاة العصر';
    // else if (id == 8)
    //   return 'أذكار دبر صلاة المغرب';
    // else if (id == 9)
    //   return 'أذكار دبر صلاة العشاء';
    // else
    //   return '';
  }

  static Future<void> cancelNotification(int notificationId) async {
    await _notification.cancel(notificationId);
  }
}
