import 'package:flutter/material.dart';
import '../utils/db_helper.dart';
import '../utils/notification_service.dart';

class NoteProvider with ChangeNotifier {
  List<Map<String, dynamic>> _allNotes = [];
  List<Map<String, dynamic>> get notes => _allNotes;

  Future<void> fetchAllNotes() async {
    _allNotes = await DBHelper.getAllNotes();
    notifyListeners();
  }

  // Deprecated helper to fetch notes by date. Included for compatibility during transition.
  Future<void> fetchNotesByDate(String date) async {
    await fetchAllNotes();
  }

  List<Map<String, dynamic>> getNotesForDate(String date) {
    return _allNotes.where((n) => n['date'] == date).toList();
  }

  bool hasNotesForDate(String date) {
    return _allNotes.any((n) => n['date'] == date);
  }

  Future<void> addNote(String note, String date, {DateTime? reminderTime}) async {
    final id = await DBHelper.insertNote({
      'note': note,
      'date': date,
      'isDone': 0,
      'reminderTime': reminderTime?.toIso8601String(),
    });
    print("NoteProvider: Note added with ID: $id for date $date");
    
    if (reminderTime != null) {
      print("NoteProvider: Scheduling reminder for $reminderTime");
      await NotificationService.scheduleNotification(id, "ማሳሰቢያ", note, reminderTime);
    }
    
    await fetchAllNotes();
  }

  Future<void> toggleNoteStatus(int id, int isDone, String date) async {
    await DBHelper.updateNoteStatus(id, isDone);
    if (isDone == 1) {
      await NotificationService.cancelNotification(id);
    }
    await fetchAllNotes();
  }

  Future<void> deleteNote(int id, String date) async {
    await DBHelper.deleteNote(id);
    await NotificationService.cancelNotification(id);
    await fetchAllNotes();
  }

  Future<void> updateNote(int id, String note, String date, {DateTime? reminderTime, bool updateReminder = false}) async {
    if (updateReminder) {
      await DBHelper.updateNote(id, note, reminderTime: reminderTime);
      await NotificationService.cancelNotification(id);
      if (reminderTime != null) {
        await NotificationService.scheduleNotification(id, "ማሳሰቢያ", note, reminderTime);
      }
    } else {
      // Find the existing note to preserve the reminderTime
      final existingNote = _allNotes.firstWhere((n) => n['id'] == id);
      final existingReminderStr = existingNote['reminderTime'];
      final DateTime? existingReminder = existingReminderStr != null ? DateTime.tryParse(existingReminderStr) : null;
      
      await DBHelper.updateNote(id, note, reminderTime: existingReminder);
      
      // Update notification text if it has a future notification scheduled
      if (existingReminder != null && existingReminder.isAfter(DateTime.now())) {
        await NotificationService.cancelNotification(id);
        await NotificationService.scheduleNotification(id, "ማሳሰቢያ", note, existingReminder);
      }
    }
    
    await fetchAllNotes();
  }
}
