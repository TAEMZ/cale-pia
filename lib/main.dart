import 'dart:io';
import 'package:sqflite/sqflite.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:google_fonts/google_fonts.dart';
import 'providers/calendar_provider.dart';
import 'providers/note_provider.dart';
import 'providers/settings_provider.dart';
import 'widgets/calendar_view.dart';
import 'widgets/countdown_widget.dart';
import 'widgets/events_sidebar.dart';
import 'widgets/sinksar_widget.dart';
import 'screens/analysis_screen.dart';
import 'screens/converter_screen.dart';
import 'utils/notification_service.dart';
import 'utils/ethiopian_events_helper.dart';
import 'utils/bible_seeder.dart';
import 'utils/hero_seeder.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  if (Platform.isWindows || Platform.isLinux) {
    sqfliteFfiInit();
    databaseFactory = databaseFactoryFfi;
  }
  
  await NotificationService.init();
  await BibleSeeder.seedDatabase();
  await HeroSeeder.seedHeroes();
  
  final settingsProvider = SettingsProvider();
  // We wait for shared preferences to load
  await Future.delayed(const Duration(milliseconds: 500)); 
  
  await NotificationService.scheduleDailyBibleVerse(
    settingsProvider.notificationTime.hour,
    settingsProvider.notificationTime.minute,
  );
  
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => CalendarProvider()),
        ChangeNotifierProvider(create: (_) => NoteProvider()..fetchAllNotes()),
        ChangeNotifierProvider(create: (_) => settingsProvider),
      ],
      child: const EthiopianCalendarApp(),
    ),
  );
}

class EthiopianCalendarApp extends StatelessWidget {
  const EthiopianCalendarApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'መይሣው',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: Colors.black,
        primaryColor: Colors.red,
        fontFamily: GoogleFonts.notoSansEthiopic().fontFamily,
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.red,
          brightness: Brightness.dark,
          secondary: Colors.amber,
          surface: Colors.grey[900]?.withValues(alpha: 0.5),
        ),
        textTheme: GoogleFonts.notoSansEthiopicTextTheme(ThemeData.dark().textTheme),
      ),
      home: const DashboardScreen(),
    );
  }
}

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        title: const Text("መይሣው", style: TextStyle(fontWeight: FontWeight.bold, color: Colors.amber, letterSpacing: 1.5)),
        backgroundColor: Colors.transparent,
        elevation: 0,
        actions: [
          IconButton(
            icon: Icon(
              context.watch<SettingsProvider>().useGeezNumerals ? Icons.language : Icons.numbers,
              color: Colors.amber,
            ),
            tooltip: context.watch<SettingsProvider>().useGeezNumerals ? "Switch to 1,2,3" : "Switch to ፩,፪,፫",
            onPressed: () => context.read<SettingsProvider>().toggleNumeralSystem(),
          ),
          IconButton(
            icon: const Icon(Icons.sync_alt, color: Colors.amber),
            tooltip: "ቀን መለወጫ",
            onPressed: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const ConverterScreen()),
            ),
          ),
          IconButton(
            icon: const Icon(Icons.analytics_outlined, color: Colors.amber),
            onPressed: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const AnalysisScreen()),
            ),
          ),
        ],
      ),
      drawer: const EventsSidebar(),
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          color: Colors.black,
          image: DecorationImage(
            image: AssetImage('assets/adwa_hero_bg.png'),
            fit: BoxFit.cover,
            colorFilter: ColorFilter.mode(
              Colors.black54,
              BlendMode.darken,
            ),
          ),
        ),
        child: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 10),
                  const SinksarWidget(),
                  const SizedBox(height: 15),
                  const CountdownWidget(),
                  const SizedBox(height: 15),
                  const CalendarView(),
                  const SizedBox(height: 50),
                ],
            ),
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => context.read<CalendarProvider>().goToToday(),
        child: const Icon(Icons.today),
        backgroundColor: Colors.amber,
      ),
    );
  }
}
