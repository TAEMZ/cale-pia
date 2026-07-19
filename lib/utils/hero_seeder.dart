import 'dart:convert';
import 'package:flutter/services.dart';
import 'db_helper.dart';

class HeroSeeder {
  static Future<void> seedHeroes() async {
    final int count = await DBHelper.getHeroCount();
    
    // Only seed if empty
    if (count == 0) {
      try {
        final String response = await rootBundle.loadString('assets/hero_data.json');
        final List<dynamic> data = json.decode(response);
        
        for (var hero in data) {
          await DBHelper.insertHero({
            'name': hero['name'],
            'title': hero['title'],
            'description': hero['description'],
            'fact': hero['fact'],
            'details': hero['details'],
          });
        }
        print("HeroSeeder: Successfully seeded ${data.length} heroes.");
      } catch (e) {
        print("HeroSeeder: Error seeding heroes: $e");
      }
    } else {
      print("HeroSeeder: Database already has $count heroes, skipping seed.");
    }
  }
}
