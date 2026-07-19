import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:abushakir/abushakir.dart';
import '../utils/ethiopian_date_helper.dart';
import '../providers/calendar_provider.dart';
import '../providers/note_provider.dart';
import '../providers/settings_provider.dart';
import 'glass_container.dart';

class CalendarView extends StatefulWidget {
  const CalendarView({super.key});

  @override
  State<CalendarView> createState() => _CalendarViewState();
}

class _CalendarViewState extends State<CalendarView> {
  EtDatetime? _selectedDate;

  @override
  void initState() {
    super.initState();
    _selectedDate = EtDatetime.now();
  }

  List<List<int>> _buildCalendarGrid(int year, int month) {
    // Get the first day of the month
    EtDatetime firstDay = EtDatetime(year: year, month: month, day: 1);
    DateTime gregDate = DateTime.fromMillisecondsSinceEpoch(firstDay.moment);
    int startDayOfWeek = gregDate.weekday - 1; // 0 = Monday, 6 = Sunday
    
    // Determine number of days in the month
    int daysInMonth;
    if (month == 13) {
      // Pagume has 5 or 6 days depending on leap year
      daysInMonth = (year % 4 == 3) ? 6 : 5;
    } else {
      daysInMonth = 30;
    }
    
    List<List<int>> weeks = [];
    List<int> currentWeek = List.filled(7, 0);
    
    // Fill in the empty days before the first day
    for (int i = 0; i < startDayOfWeek; i++) {
      currentWeek[i] = 0;
    }
    
    // Fill in the days of the month
    for (int day = 1; day <= daysInMonth; day++) {
      currentWeek[startDayOfWeek] = day;
      startDayOfWeek++;
      
      if (startDayOfWeek == 7) {
        weeks.add(List.from(currentWeek));
        currentWeek = List.filled(7, 0);
        startDayOfWeek = 0;
      }
    }
    
    // Add the last week if it has any days
    if (currentWeek.any((d) => d != 0)) {
      weeks.add(currentWeek);
    }
    
    return weeks;
  }

  @override
  Widget build(BuildContext context) {
    final calProv = context.watch<CalendarProvider>();
    final noteProv = context.watch<NoteProvider>();
    final settingsProv = context.watch<SettingsProvider>();
    
    final weeks = _buildCalendarGrid(calProv.year, calProv.month);
    
    return Column(
      children: [
        // Month navigation
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            IconButton(
              icon: const Icon(Icons.chevron_left, color: Colors.amber),
              onPressed: () => calProv.prevMonth(),
            ),
            Text(
              "${EthiopianDateHelper.amharicMonths[calProv.month - 1]} ${calProv.year}",
              style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Colors.amber),
            ),
            IconButton(
              icon: const Icon(Icons.chevron_right, color: Colors.amber),
              onPressed: () => calProv.nextMonth(),
            ),
          ],
        ),
        const SizedBox(height: 15),
        
        // Day headers
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: EthiopianDateHelper.amharicDays
              .map((day) => Expanded(
                    child: Center(
                      child: Text(
                        day,
                        style: const TextStyle(color: Colors.grey, fontWeight: FontWeight.bold, fontSize: 12),
                      ),
                    ),
                  ))
              .toList(),
        ),
        const SizedBox(height: 10),
        
        // Calendar grid
        GlassContainer(
          isWarrior: true,
          padding: const EdgeInsets.all(10),
          child: Column(
            children: weeks.map((week) {
              return Padding(
                padding: const EdgeInsets.symmetric(vertical: 2),
                child: Row(
                  children: week.map((dayNum) {
                    if (dayNum == 0) {
                      return Expanded(child: Container(height: 45));
                    }

                    final isToday = EthiopianDateHelper.now.year == calProv.year &&
                        EthiopianDateHelper.now.month == calProv.month &&
                        EthiopianDateHelper.now.day == dayNum;
                    
                    final isSelected = _selectedDate?.day == dayNum && 
                                      _selectedDate?.month == calProv.month && 
                                      _selectedDate?.year == calProv.year;

                    final dateKey = "${calProv.year}-${calProv.month}-$dayNum";
                    final hasNotes = noteProv.hasNotesForDate(dateKey);

                    return Expanded(
                      child: GestureDetector(
                        onTap: () {
                          setState(() {
                            _selectedDate = EtDatetime(year: calProv.year, month: calProv.month, day: dayNum);
                          });
                        },
                        child: Container(
                          height: 45,
                          margin: const EdgeInsets.all(2),
                          decoration: BoxDecoration(
                            color: isSelected 
                                ? Colors.red.withValues(alpha: 0.6) 
                                : (isToday ? Colors.amber.withValues(alpha: 0.3) : Colors.transparent),
                            borderRadius: BorderRadius.circular(8),
                            border: Border.all(
                              color: isToday ? Colors.amber : (isSelected ? Colors.red : (hasNotes ? Colors.amber.withValues(alpha: 0.5) : Colors.white10)),
                              width: (isToday || isSelected) ? 2 : 1,
                            ),
                          ),
                          child: Center(
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text(
                                  EthiopianDateHelper.formatNumber(dayNum, settingsProv.useGeezNumerals),
                                  style: TextStyle(
                                    color: (isSelected || isToday) ? Colors.white : Colors.white70,
                                    fontWeight: (isSelected || isToday) ? FontWeight.bold : FontWeight.normal,
                                    fontSize: 14,
                                  ),
                                ),
                                if (hasNotes)
                                  Container(
                                    margin: const EdgeInsets.only(top: 2),
                                    width: 4,
                                    height: 4,
                                    decoration: const BoxDecoration(
                                      color: Colors.amber,
                                      shape: BoxShape.circle,
                                    ),
                                  ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    );
                  }).toList(),
                ),
              );
            }).toList(),
          ),
        ),
        const SizedBox(height: 20),
        if (_selectedDate != null) _buildNoteSection(context, noteProv),
      ],
    );
  }

  Widget _buildNoteSection(BuildContext context, NoteProvider noteProv) {
    String dateKey = "${_selectedDate!.year}-${_selectedDate!.month}-${_selectedDate!.day}";
    final notes = noteProv.getNotesForDate(dateKey);
    
    return GlassContainer(
      isWarrior: true,
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    "የዕለት ማስታወሻ",
                    style: TextStyle(fontWeight: FontWeight.w900, fontSize: 18, color: Colors.amber, letterSpacing: 1.2),
                  ),
                  Text(
                    "${EthiopianDateHelper.amharicMonths[_selectedDate!.month - 1]} ${_selectedDate!.day} ቀን፣ ${_selectedDate!.year} ዓ.ም",
                    style: TextStyle(fontSize: 12, color: Colors.amber.withValues(alpha: 0.6), fontWeight: FontWeight.bold),
                  ),
                ],
              ),
              IconButton(
                icon: const Icon(Icons.add_circle_outline, color: Colors.amber),
                onPressed: () => _showAddNoteDialog(context, noteProv, _selectedDate!),
              ),
            ],
          ),
          if (notes.isEmpty)
            const Text("ምንም ማስታወሻ የለም።", style: TextStyle(color: Colors.grey))
          else
            ListView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: notes.length,
              itemBuilder: (context, index) {
                final note = notes[index];
                return Container(
                  margin: const EdgeInsets.only(top: 10),
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: Colors.amber.withValues(alpha: 0.05),
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(color: Colors.amber.withValues(alpha: 0.2)),
                  ),
                  child: Row(
                    children: [
                      Checkbox(
                        value: note['isDone'] == 1,
                        onChanged: (val) => noteProv.toggleNoteStatus(note['id'], val! ? 1 : 0, dateKey),
                        activeColor: Colors.amber,
                        checkColor: Colors.black,
                        side: const BorderSide(color: Colors.amber),
                      ),
                      Expanded(
                        child: GestureDetector(
                          onTap: () => _showEditNoteDialog(context, noteProv, note, dateKey),
                          child: Text(
                            note['note'],
                            style: TextStyle(
                              fontSize: 14,
                              decoration: note['isDone'] == 1 ? TextDecoration.lineThrough : null,
                              color: note['isDone'] == 1 ? Colors.grey : Colors.white,
                            ),
                          ),
                        ),
                      ),
                      IconButton(
                        icon: const Icon(Icons.delete_outline, color: Colors.redAccent, size: 20),
                        onPressed: () => noteProv.deleteNote(note['id'], dateKey),
                      ),
                    ],
                  ),
                );
              },
            ),
        ],
      ),
    );
  }

  void _showEditNoteDialog(BuildContext context, NoteProvider noteProv, Map<String, dynamic> note, String dateKey) {
    final controller = TextEditingController(text: note['note']);
    final ethDate = _selectedDate!;
    
    final existingReminderStr = note['reminderTime'];
    DateTime? reminderDateTime = existingReminderStr != null ? DateTime.tryParse(existingReminderStr) : null;
    TimeOfDay? selectedTime = reminderDateTime != null ? TimeOfDay.fromDateTime(reminderDateTime) : null;
    
    showDialog(
      context: context,
      builder: (context) => StatefulBuilder(
        builder: (context, setDialogState) => AlertDialog(
          backgroundColor: const Color(0xFF1A1A1A),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
          title: const Text("ማስታወሻ ያርሙ", style: TextStyle(color: Colors.amber)),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: controller,
                style: const TextStyle(color: Colors.white),
                decoration: const InputDecoration(
                  hintText: "ማስታወሻ ይጻፉ...",
                  hintStyle: TextStyle(color: Colors.white24),
                  enabledBorder: UnderlineInputBorder(borderSide: BorderSide(color: Colors.amber)),
                ),
                autofocus: true,
              ),
              const SizedBox(height: 20),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  TextButton.icon(
                    icon: const Icon(Icons.alarm, color: Colors.amber),
                    label: Text(
                      selectedTime == null ? "ማሳሰቢያ ይጨምሩ" : "ሰዓት፡ ${selectedTime!.format(context)}",
                      style: const TextStyle(color: Colors.amber),
                    ),
                    onPressed: () async {
                      final time = await showTimePicker(
                        context: context,
                        initialTime: selectedTime ?? TimeOfDay.now(),
                        builder: (context, child) {
                          return Theme(
                            data: ThemeData.dark().copyWith(
                              colorScheme: const ColorScheme.dark(primary: Colors.amber),
                            ),
                            child: child!,
                          );
                        },
                      );
                      if (time != null) {
                        setDialogState(() {
                          selectedTime = time;
                          final gregDate = DateTime.fromMillisecondsSinceEpoch(ethDate.moment);
                          reminderDateTime = DateTime(
                            gregDate.year,
                            gregDate.month,
                            gregDate.day,
                            time.hour,
                            time.minute,
                          );
                        });
                      }
                    },
                  ),
                  if (selectedTime != null)
                    IconButton(
                      icon: const Icon(Icons.clear, color: Colors.redAccent, size: 20),
                      onPressed: () {
                        setDialogState(() {
                          selectedTime = null;
                          reminderDateTime = null;
                        });
                      },
                    ),
                ],
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text("ሰርዝ", style: TextStyle(color: Colors.grey)),
            ),
            ElevatedButton(
              onPressed: () {
                if (controller.text.isNotEmpty) {
                  if (reminderDateTime != null && reminderDateTime!.isBefore(DateTime.now())) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text("የማሳሰቢያ ሰዓት ካለፈው ሰዓት መሆን አይችልም!"),
                        backgroundColor: Colors.redAccent,
                        behavior: SnackBarBehavior.floating,
                      ),
                    );
                    return;
                  }
                  noteProv.updateNote(
                    note['id'],
                    controller.text,
                    dateKey,
                    reminderTime: reminderDateTime,
                    updateReminder: true,
                  );
                  Navigator.pop(context);
                }
              },
              style: ElevatedButton.styleFrom(backgroundColor: Colors.amber),
              child: const Text("አዘምን", style: TextStyle(color: Colors.black)),
            ),
          ],
        ),
      ),
    );
  }

  void _showAddNoteDialog(BuildContext context, NoteProvider noteProv, EtDatetime ethDate) {
    final controller = TextEditingController();
    TimeOfDay? selectedTime;
    DateTime? reminderDateTime;
    String dateKey = "${ethDate.year}-${ethDate.month}-${ethDate.day}";
    
    showDialog(
      context: context,
      builder: (context) => StatefulBuilder(
        builder: (context, setDialogState) => AlertDialog(
          backgroundColor: Colors.grey[900],
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
          title: const Text("አዲስ ማስታወሻ", style: TextStyle(color: Colors.amber)),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: controller,
                autofocus: true,
                style: const TextStyle(color: Colors.white),
                decoration: const InputDecoration(
                  hintText: "ምን ለማድረግ አሰቡ?",
                  hintStyle: TextStyle(color: Colors.white38),
                  enabledBorder: UnderlineInputBorder(borderSide: BorderSide(color: Colors.amber)),
                ),
              ),
              const SizedBox(height: 20),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  TextButton.icon(
                    icon: const Icon(Icons.alarm, color: Colors.amber),
                    label: Text(
                      selectedTime == null ? "ማሳሰቢያ ይጨምሩ" : "ሰዓት፡ ${selectedTime!.format(context)}",
                      style: const TextStyle(color: Colors.amber),
                    ),
                    onPressed: () async {
                      final time = await showTimePicker(
                        context: context,
                        initialTime: TimeOfDay.now(),
                        builder: (context, child) {
                          return Theme(
                            data: ThemeData.dark().copyWith(
                              colorScheme: const ColorScheme.dark(primary: Colors.amber),
                            ),
                            child: child!,
                          );
                        },
                      );
                      if (time != null) {
                        setDialogState(() {
                          selectedTime = time;
                          final gregDate = DateTime.fromMillisecondsSinceEpoch(ethDate.moment);
                          reminderDateTime = DateTime(
                            gregDate.year,
                            gregDate.month,
                            gregDate.day,
                            time.hour,
                            time.minute,
                          );
                        });
                      }
                    },
                  ),
                  if (selectedTime != null)
                    IconButton(
                      icon: const Icon(Icons.clear, color: Colors.redAccent, size: 20),
                      onPressed: () {
                        setDialogState(() {
                          selectedTime = null;
                          reminderDateTime = null;
                        });
                      },
                    ),
                ],
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text("ሰርዝ", style: TextStyle(color: Colors.grey)),
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(backgroundColor: Colors.amber),
              onPressed: () {
                if (controller.text.isNotEmpty) {
                  if (reminderDateTime != null && reminderDateTime!.isBefore(DateTime.now())) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text("የማሳሰቢያ ሰዓት ካለፈው ሰዓት መሆን አይችልም!"),
                        backgroundColor: Colors.redAccent,
                        behavior: SnackBarBehavior.floating,
                      ),
                    );
                    return;
                  }
                  noteProv.addNote(controller.text, dateKey, reminderTime: reminderDateTime);
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text(reminderDateTime != null 
                          ? "ማስታወሻ ተቀምጧል (ማሳሰቢያ ተጨምሯል)" 
                          : "ማስታወሻ ተቀምጧል"),
                      backgroundColor: Colors.amber,
                      behavior: SnackBarBehavior.floating,
                    ),
                  );
                  Navigator.pop(context);
                }
              },
              child: const Text("አስቀምጥ", style: TextStyle(color: Colors.black)),
            ),
          ],
        ),
      ),
    );
  }
}
