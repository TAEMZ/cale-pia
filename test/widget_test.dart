import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:sqflite/src/sqflite_plugin.dart'; // Import SqflitePlugin
import 'package:flutter/services.dart';
import 'package:ethiopian_calendar/main.dart';
import 'package:ethiopian_calendar/providers/calendar_provider.dart';
import 'package:ethiopian_calendar/providers/note_provider.dart';
import 'package:ethiopian_calendar/providers/settings_provider.dart';

void main() {
  setUpAll(() {
    TestWidgetsFlutterBinding.ensureInitialized();
    GoogleFonts.config.allowRuntimeFetching = false;
    SharedPreferences.setMockInitialValues({});
    
    // Register standard sqflite factory for platform channel mocking
    SqflitePlugin.registerWith();
    
    const sqfliteChannel = MethodChannel('plugins.flutter.io/sqflite');
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(sqfliteChannel, (MethodCall methodCall) async {
      if (methodCall.method == 'getDatabasesPath') {
        return 'mock_db_path';
      }
      if (methodCall.method == 'openDatabase') {
        return {'id': 1};
      }
      if (methodCall.method == 'query') {
        return [];
      }
      if (methodCall.method == 'execute') {
        return null;
      }
      return null;
    });
  });

  testWidgets('Counter increments smoke test', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(
      MultiProvider(
        providers: [
          ChangeNotifierProvider(create: (_) => CalendarProvider()),
          ChangeNotifierProvider(create: (_) => NoteProvider()..fetchAllNotes()),
          ChangeNotifierProvider(create: (_) => SettingsProvider()),
        ],
        child: const EthiopianCalendarApp(),
      ),
    );

    // Verify that the app shows some Amharic greetings or text.
    expect(find.textContaining('መይሣው'), findsWidgets);
  });
}
