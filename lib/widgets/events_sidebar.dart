import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../utils/ethiopian_events_helper.dart';
import '../utils/notification_service.dart';
import '../providers/settings_provider.dart';
import '../screens/bahire_hasab_screen.dart';
import 'glass_container.dart';

class EventsSidebar extends StatefulWidget {
  const EventsSidebar({super.key});

  @override
  State<EventsSidebar> createState() => _EventsSidebarState();
}

class _EventsSidebarState extends State<EventsSidebar> {
  String _selectedCategory = 'Holidays';

  @override
  Widget build(BuildContext context) {
    return Drawer(
      backgroundColor: Colors.black,
      child: SafeArea(
        child: Column(
          children: [
            // Category Tabs
            Container(
              padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 12),
              child: Row(
                children: [
                  _buildCategoryTab('Holidays'),
                  _buildCategoryTab('Fasting'),
                  _buildCategoryTab('Historic'),
                  _buildCategoryTab('Settings'),
                ],
              ),
            ),

            const Divider(color: Colors.white10, height: 1),

            // Content
            Expanded(
              child: _buildCategoryContent(),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCategoryTab(String category) {
    final isSelected = _selectedCategory == category;
    return Expanded(
      child: GestureDetector(
        onTap: () {
          setState(() {
            _selectedCategory = category;
          });
        },
        child: Container(
          margin: const EdgeInsets.symmetric(horizontal: 4),
          padding: const EdgeInsets.symmetric(vertical: 12),
          decoration: BoxDecoration(
            color: isSelected ? Colors.amber.withValues(alpha: 0.3) : Colors.transparent,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: isSelected ? Colors.amber.withValues(alpha: 0.6) : Colors.white10,
              width: 1,
            ),
          ),
          child: Center(
            child: Text(
              _getAmharicCategory(category),
              style: TextStyle(
                color: isSelected ? Colors.amber : Colors.grey[400],
                fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                fontSize: 12,
              ),
            ),
          ),
        ),
      ),
    );
  }

  String _getAmharicCategory(String category) {
    switch (category) {
      case 'Holidays': return 'በዓላት';
      case 'Fasting': return 'አጽዋማት';
      case 'Historic': return 'ታሪካዊ';
      case 'Settings': return 'ማስተካከያ';
      default: return category;
    }
  }

  Widget _buildCategoryContent() {
    switch (_selectedCategory) {
      case 'Holidays':
        return _buildHolidaysList();
      case 'Fasting':
        return _buildFastingList();
      case 'Historic':
        return _buildHistoricList();
      case 'Settings':
        return _buildSettingsContent();
      default:
        return Container();
    }
  }

  Widget _buildSettingsContent() {
    final settings = context.watch<SettingsProvider>();
    final time = settings.notificationTime;

    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            "የማሳወቂያ ማስተካከያ",
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            "ዕለታዊ የመጽሐፍ ቅዱስ ጥቅስ የሚላክበትን ሰዓት ይምረጡ።",
            style: TextStyle(
              fontSize: 14,
              color: Colors.grey[400],
            ),
          ),
          const SizedBox(height: 24),
          GlassContainer(
            isWarrior: true,
            padding: const EdgeInsets.all(20),
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      "የማሳወቂያ ሰዓት",
                      style: TextStyle(
                        fontSize: 16,
                        color: Colors.white,
                      ),
                    ),
                    TextButton(
                      onPressed: () async {
                        final pickedTime = await showTimePicker(
                          context: context,
                          initialTime: time,
                          builder: (context, child) {
                            return Theme(
                              data: ThemeData.dark().copyWith(
                                colorScheme: const ColorScheme.dark(
                                  primary: Colors.amber,
                                  onPrimary: Colors.black,
                                  surface: Color(0xFF121212),
                                  onSurface: Colors.white,
                                ),
                              ),
                              child: child!,
                            );
                          },
                        );

                        if (pickedTime != null) {
                          await settings.setNotificationTime(pickedTime);
                          // Re-schedule notification
                          await NotificationService.scheduleDailyBibleVerse(
                            pickedTime.hour,
                            pickedTime.minute,
                          );
                        }
                      },
                      child: Text(
                        "${time.hour.toString().padLeft(2, '0')}:${time.minute.toString().padLeft(2, '0')}",
                        style: const TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                          color: Colors.amber,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 32),
          const Text(
            "ተጨማሪ መሣሪያዎች",
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
          const SizedBox(height: 12),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton.icon(
              onPressed: () {
                Navigator.of(context).push(
                  MaterialPageRoute(builder: (_) => const BahireHasabScreen()),
                );
              },
              icon: const Icon(Icons.calculate_outlined, color: Colors.black),
              label: const Text(
                "ባሕረ ሐሳብ (ቀመር)",
                style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
              ),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.amber,
                padding: const EdgeInsets.symmetric(vertical: 16),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHolidaysList() {
    final holidays = EthiopianEventsHelper.getMajorHolidays();
    
    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: holidays.length,
      itemBuilder: (context, index) {
        final holiday = holidays[index];
        final daysUntil = EthiopianEventsHelper.daysUntil(
          holiday['month'],
          holiday['day'],
        );
        final dailyStory = EthiopianEventsHelper.getRandomStory(
          List<String>.from(holiday['stories']),
        );

        return Container(
          margin: const EdgeInsets.only(bottom: 16),
          child: GlassContainer(
            isWarrior: true,
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: Text(
                        holiday['name'],
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                      decoration: BoxDecoration(
                        color: Colors.amber.withValues(alpha: 0.2),
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: Colors.amber.withValues(alpha: 0.5)),
                      ),
                      child: Text(
                        '$daysUntil days',
                        style: const TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                          color: Colors.amber,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                Text(
                  holiday['englishName'],
                  style: TextStyle(
                    fontSize: 13,
                    color: Colors.grey[400],
                    fontStyle: FontStyle.italic,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  holiday['date'],
                  style: TextStyle(
                    fontSize: 12,
                    color: Colors.grey[500],
                  ),
                ),
                const SizedBox(height: 12),
                const Divider(color: Colors.white10, height: 1),
                const SizedBox(height: 12),
                Text(
                  'Did you know?',
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                    color: Colors.grey[300],
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  dailyStory,
                  style: TextStyle(
                    fontSize: 12,
                    color: Colors.grey[400],
                    height: 1.5,
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildFastingList() {
    final fastings = EthiopianEventsHelper.getFastingPeriods();
    
    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: fastings.length,
      itemBuilder: (context, index) {
        final fasting = fastings[index];
        final dailyStory = EthiopianEventsHelper.getRandomStory(
          List<String>.from(fasting['stories']),
        );

        return Container(
          margin: const EdgeInsets.only(bottom: 16),
          child: GlassContainer(
            isWarrior: true,
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: Text(
                        fasting['name'],
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                      decoration: BoxDecoration(
                        color: Colors.red.withValues(alpha: 0.2),
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: Colors.red.withValues(alpha: 0.5)),
                      ),
                      child: Text(
                        '${fasting['duration']} days',
                        style: const TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                          color: Colors.redAccent,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                Text(
                  fasting['englishName'],
                  style: TextStyle(
                    fontSize: 13,
                    color: Colors.grey[400],
                    fontStyle: FontStyle.italic,
                  ),
                ),
                const SizedBox(height: 12),
                const Divider(color: Colors.white10, height: 1),
                const SizedBox(height: 12),
                Text(
                  'Significance',
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                    color: Colors.grey[300],
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  fasting['significance'],
                  style: TextStyle(
                    fontSize: 12,
                    color: Colors.grey[400],
                    height: 1.5,
                  ),
                ),
                const SizedBox(height: 12),
                Text(
                  'Fasting Rules',
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                    color: Colors.grey[300],
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  fasting['rules'],
                  style: TextStyle(
                    fontSize: 12,
                    color: Colors.grey[400],
                    height: 1.5,
                  ),
                ),
                const SizedBox(height: 12),
                const Divider(color: Colors.white10, height: 1),
                const SizedBox(height: 12),
                Text(
                  'Did you know?',
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                    color: Colors.grey[300],
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  dailyStory,
                  style: TextStyle(
                    fontSize: 12,
                    color: Colors.grey[400],
                    height: 1.5,
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildHistoricList() {
    final historic = EthiopianEventsHelper.getHistoricDays();
    
    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: historic.length,
      itemBuilder: (context, index) {
        final event = historic[index];
        final daysUntil = EthiopianEventsHelper.daysUntil(
          event['month'],
          event['day'],
        );
        final dailyStory = EthiopianEventsHelper.getRandomStory(
          List<String>.from(event['stories']),
        );

        return Container(
          margin: const EdgeInsets.only(bottom: 16),
          child: GlassContainer(
            isWarrior: true,
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: Text(
                        event['name'],
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                      decoration: BoxDecoration(
                        color: Colors.blue.withValues(alpha: 0.2),
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: Colors.blue.withValues(alpha: 0.5)),
                      ),
                      child: Text(
                        '$daysUntil days',
                        style: const TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                          color: Colors.blueAccent,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                Text(
                  '${event['englishName']} (${event['year']})',
                  style: TextStyle(
                    fontSize: 13,
                    color: Colors.grey[400],
                    fontStyle: FontStyle.italic,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  event['date'],
                  style: TextStyle(
                    fontSize: 12,
                    color: Colors.grey[500],
                  ),
                ),
                const SizedBox(height: 12),
                const Divider(color: Colors.white10, height: 1),
                const SizedBox(height: 12),
                Text(
                  'Historical Significance',
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                    color: Colors.grey[300],
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  event['description'],
                  style: TextStyle(
                    fontSize: 12,
                    color: Colors.grey[400],
                    height: 1.5,
                  ),
                ),
                const SizedBox(height: 12),
                const Divider(color: Colors.white10, height: 1),
                const SizedBox(height: 12),
                Text(
                  'Did you know?',
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                    color: Colors.grey[300],
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  dailyStory,
                  style: TextStyle(
                    fontSize: 12,
                    color: Colors.grey[400],
                    height: 1.5,
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
