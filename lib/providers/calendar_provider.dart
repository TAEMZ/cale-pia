import 'package:flutter/material.dart';
import 'package:abushakir/abushakir.dart';

class CalendarProvider with ChangeNotifier {
  EtDatetime _viewDate = EtDatetime.now();

  EtDatetime get viewDate => _viewDate;
  int get year => _viewDate.year;
  int get month => _viewDate.month;

  void nextMonth() {
    int nextMonth = _viewDate.month + 1;
    int nextYear = _viewDate.year;
    
    if (nextMonth > 13) {
      nextMonth = 1;
      nextYear++;
    }
    _viewDate = EtDatetime(year: nextYear, month: nextMonth, day: 1);
    notifyListeners();
  }

  void previousMonth() {
    int prevMonth = _viewDate.month - 1;
    int prevYear = _viewDate.year;
    
    if (prevMonth < 1) {
      prevMonth = 13;
      prevYear--;
    }
    _viewDate = EtDatetime(year: prevYear, month: prevMonth, day: 1);
    notifyListeners();
  }

  void prevMonth() => previousMonth();

  void goToToday() {
    _viewDate = EtDatetime.now();
    notifyListeners();
  }
}
