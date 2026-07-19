import 'dart:convert';
import 'package:flutter/services.dart';
import 'db_helper.dart';

class BibleSeeder {
  static Future<void> seedDatabase() async {
    try {
      final count = await DBHelper.getVerseCount();
      if (count > 0) {
        print("BibleSeeder: Database already seeded ($count verses).");
        return;
      }

      print("BibleSeeder: Loading verses from JSON asset...");
      final String jsonContent = await rootBundle.loadString('assets/bible_data.json');
      await importFromJson(jsonContent);
      print("BibleSeeder: Seeding successful!");
    } catch (e) {
      print("BibleSeeder Error: $e");
    }
  }

  // Future improvement: Method to import from external JSON file
  static Future<void> importFromJson(String jsonContent) async {
    final List<dynamic> data = jsonDecode(jsonContent);
    for (var item in data) {
        await DBHelper.insertVerse({
            'reference': item['ref'] ?? 'Unknown',
            'geez': item['geez'] ?? '',
            'amharic': item['amharic'] ?? '',
            'english': item['english'] ?? '',
        });
    }
  }
}
