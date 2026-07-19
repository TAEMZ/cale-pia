import 'dart:async';
import 'package:flutter/material.dart';
import '../utils/ethiopian_date_helper.dart';
import 'glass_container.dart';

class CountdownWidget extends StatefulWidget {
  const CountdownWidget({super.key});

  @override
  State<CountdownWidget> createState() => _CountdownWidgetState();
}

class _CountdownWidgetState extends State<CountdownWidget> {
  late Timer _timer;
  Duration _timeLeft = EthiopianDateHelper.timeUntilNewYear();
  bool _isExpanded = true;

  @override
  void initState() {
    super.initState();
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (mounted) {
        setState(() {
          _timeLeft = EthiopianDateHelper.timeUntilNewYear();
        });
      }
    });
  }

  @override
  void dispose() {
    _timer.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    int days = _timeLeft.inDays;
    int hours = _timeLeft.inHours % 24;
    int minutes = _timeLeft.inMinutes % 60;
    int seconds = _timeLeft.inSeconds % 60;
    double progress = EthiopianDateHelper.getYearProgress();

    return GestureDetector(
      onTap: () {
        setState(() {
          _isExpanded = !_isExpanded;
        });
      },
      child: GlassContainer(
        isWarrior: true,
        padding: const EdgeInsets.all(20),
        child: AnimatedSize(
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeInOut,
          child: Column(
            children: [
              if (!_isExpanded)
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(Icons.timer_outlined, color: Colors.amber, size: 20),
                    const SizedBox(width: 10),
                    Text(
                      "አዲስ ዓመት: $days ቀናት የቀሩ",
                      style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
                    ),
                    const Spacer(),
                    Text(
                      "${(progress * 100).toStringAsFixed(1)}%",
                      style: const TextStyle(color: Colors.amber, fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(width: 8),
                    const Icon(Icons.keyboard_arrow_down, color: Colors.grey, size: 24),
                  ],
                )
              else ...[
                const Text(
                  "ለአዲሱ ዓመት የቀረው ጊዜ",
                  style: TextStyle(fontSize: 16, color: Colors.grey, fontWeight: FontWeight.w500),
                ),
                const SizedBox(height: 15),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    _buildTimeUnit("$days", "ቀናት"),
                    _buildTimeUnit("$hours", "ሰዓታት"),
                    _buildTimeUnit("$minutes", "ደቂቃዎች"),
                    _buildTimeUnit("$seconds", "ሰከንዶች"),
                  ],
                ),
                const SizedBox(height: 25),
                const Divider(color: Colors.white10),
                const SizedBox(height: 20),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      "የዓመት ጉዞ",
                      style: TextStyle(fontSize: 14, color: Colors.grey),
                    ),
                    Text(
                      "${(progress * 100).toStringAsFixed(1)}% ተጠናቋል",
                      style: const TextStyle(
                        color: Colors.amber, 
                        fontSize: 14, 
                        fontWeight: FontWeight.bold
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                LinearProgressIndicator(
                  value: progress,
                  backgroundColor: Colors.white10,
                  color: Colors.amber,
                  minHeight: 8,
                  borderRadius: BorderRadius.circular(4),
                ),
                const SizedBox(height: 15),
                const Icon(
                  Icons.keyboard_arrow_up,
                  color: Colors.grey,
                  size: 24,
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTimeUnit(String value, String label) {
    return Column(
      children: [
        Text(
          value,
          style: const TextStyle(fontSize: 28, fontWeight: FontWeight.bold, color: Colors.redAccent),
        ),
        Text(
          label,
          style: const TextStyle(fontSize: 12, color: Colors.grey),
        ),
      ],
    );
  }
}
