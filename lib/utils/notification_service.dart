import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:timezone/timezone.dart' as tz;
import 'package:timezone/data/latest.dart' as tz;
import 'package:flutter_timezone/flutter_timezone.dart';
import 'ethiopian_bible_verses.dart';
import 'db_helper.dart';

class NotificationService {
  static final FlutterLocalNotificationsPlugin _notificationsPlugin = FlutterLocalNotificationsPlugin();

  static Future<void> init() async {
    try {
      tz.initializeTimeZones();
      final timezoneInfo = await FlutterTimezone.getLocalTimezone();
      final String timeZoneName = timezoneInfo.identifier;
      print("NotificationService: Setting timezone to $timeZoneName");
      tz.setLocalLocation(tz.getLocation(timeZoneName));

      const AndroidInitializationSettings initializationSettingsAndroid = 
          AndroidInitializationSettings('@mipmap/ic_launcher');
      
      const InitializationSettings initializationSettings = 
          InitializationSettings(android: initializationSettingsAndroid);
          
      final initialized = await _notificationsPlugin.initialize(
        initializationSettings,
        onDidReceiveNotificationResponse: (details) {
          print("NotificationService: Notification tapped: ${details.payload}");
        },
      );
      print("NotificationService: Initialized: $initialized");

      // Request permissions for Android 13+
      final permissionGranted = await _notificationsPlugin.resolvePlatformSpecificImplementation<
          AndroidFlutterLocalNotificationsPlugin>()?.requestNotificationsPermission();
      print("NotificationService: Permission granted: $permissionGranted");
      
    } catch (e) {
      print("NotificationService Error: $e");
    }
  }

  // Send an immediate notification for testing
  static Future<void> showTestNotification() async {
    print("NotificationService: Sending test notification...");
    await _notificationsPlugin.show(
      888,
      "የሙከራ መልዕክት",
      "ይህ የሙከራ ማሳሰቢያ ነው - የእርስዎ ማሳሰቢያዎች እየሠሩ ነው!",
      const NotificationDetails(
        android: AndroidNotificationDetails(
          'test_channel',
          'Test Notifications',
          channelDescription: 'Used for testing notification system',
          importance: Importance.max,
          priority: Priority.high,
          showWhen: true,
          icon: '@mipmap/ic_launcher',
        ),
      ),
    );
  }

  static Future<void> scheduleNotification(int id, String title, String body, DateTime scheduledTime) async {
    try {
      final tzTime = tz.TZDateTime.from(scheduledTime, tz.local);
      print("NotificationService: Attempting to schedule ID: $id at $tzTime");
      
      await _notificationsPlugin.zonedSchedule(
        id,
        title,
        body,
        tzTime,
        const NotificationDetails(
          android: AndroidNotificationDetails(
            'luel_reminders',
            'Reminders',
            channelDescription: 'Reminders for your notes and tasks',
            importance: Importance.max,
            priority: Priority.high,
            showWhen: true,
            icon: '@mipmap/ic_launcher',
            fullScreenIntent: false,
          ),
        ),
        androidScheduleMode: AndroidScheduleMode.inexactAllowWhileIdle,
      );
      print("NotificationService: SUCCESSFULLY scheduled ID: $id");
    } catch (e) {
      print("NotificationService: FAILED to schedule ID: $id - Error: $e");
    }
  }

  static Future<void> cancelNotification(int id) async {
    await _notificationsPlugin.cancel(id);
  }

  // Schedule daily Bible verse notification at user-specified time
  static Future<void> scheduleDailyBibleVerse(int hour, int minute) async {
    final location = tz.local;
    final now = tz.TZDateTime.now(location);
    
    // We'll schedule the next 7 days of verses so they get variety even without opening the app
    final versesFromDb = await DBHelper.getAllVerses();
    final versesFallback = EthiopianBibleVerses.getDailyVerses();
    final hasDbVerses = versesFromDb.isNotEmpty;
    
    final dayOfYear = now.difference(tz.TZDateTime(location, now.year, 1, 1)).inDays;

    for (int i = 0; i < 7; i++) {
        tz.TZDateTime scheduledDate = tz.TZDateTime(
          location,
          now.year,
          now.month,
          now.day + i,
          hour, 
          minute,
        );

        if (scheduledDate.isBefore(now)) {
          scheduledDate = scheduledDate.add(const Duration(days: 1));
        }

        final int verseIndex = ((dayOfYear + i) % (hasDbVerses ? versesFromDb.length : versesFallback.length)).toInt();
        
        String ref, content;
        if (hasDbVerses) {
            final v = versesFromDb[verseIndex];
            ref = v['reference'] ?? 'Unknown';
            content = '${v['geez']}\n\n${v['amharic']}\n\n${v['english']}';
        } else {
            final v = versesFallback[verseIndex];
            ref = v['reference'] ?? 'Unknown';
            content = '${v['geez']}\n\n${v['amharic']}';
        }

        print("NotificationService: Scheduling daily verse (Day +$i) for $scheduledDate");

        await _notificationsPlugin.zonedSchedule(
          900 + i, // Unique IDs 900-906
          ref,
          content,
          scheduledDate,
          const NotificationDetails(
            android: AndroidNotificationDetails(
              'daily_bible_verse',
              'Daily Bible Verse',
              channelDescription: 'Daily Ethiopian Orthodox Bible verse',
              importance: Importance.high,
              priority: Priority.high,
              icon: '@mipmap/ic_launcher',
              styleInformation: BigTextStyleInformation(''),
            ),
          ),
          androidScheduleMode: AndroidScheduleMode.inexactAllowWhileIdle,
        );
    }
  }

  // Schedule a test notification for 1 minute from now
  static Future<void> schedule1MinuteTest() async {
    final now = tz.TZDateTime.now(tz.local);
    final scheduledDate = now.add(const Duration(minutes: 1));
    
    print("NotificationService: Scheduling 1-minute test for $scheduledDate");

    await _notificationsPlugin.zonedSchedule(
      777,
      "የሙከራ ማሳሰቢያ",
      "ይህ ከ1 ደቂቃ በፊት ያዘዙት የሙከራ ማሳሰቢያ ነው። ሁሉም ነገር በትክክል እየሠራ ነው!",
      scheduledDate,
      const NotificationDetails(
        android: AndroidNotificationDetails(
          'test_reminders',
          'Fast Test Reminders',
          importance: Importance.max,
          priority: Priority.high,
          icon: '@mipmap/ic_launcher',
        ),
      ),
      androidScheduleMode: AndroidScheduleMode.inexactAllowWhileIdle,
    );
  }

  // Show today's Bible verse notification immediately
  static Future<void> showTodaysBibleVerse() async {
    final verse = await EthiopianBibleVerses.getVerseOfDayAsync();
    print("NotificationService: Showing immediate verse: ${verse['reference']}");
    
    await _notificationsPlugin.show(
      998,
      verse['reference']!,
      '${verse['geez']}\n\n${verse['amharic']}\n\n${verse['english']}',
      const NotificationDetails(
        android: AndroidNotificationDetails(
          'bible_verse',
          'Bible Verse',
          channelDescription: 'Ethiopian Orthodox Bible verses',
          importance: Importance.high,
          priority: Priority.high,
          icon: '@mipmap/ic_launcher',
          styleInformation: BigTextStyleInformation(''),
        ),
      ),
    );
  }
}
