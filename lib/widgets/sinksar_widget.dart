import 'dart:async';
import 'package:flutter/material.dart';
import '../utils/db_helper.dart';
import 'glass_container.dart';

class SinksarWidget extends StatefulWidget {
  const SinksarWidget({super.key});

  @override
  State<SinksarWidget> createState() => _SinksarWidgetState();
}

class _SinksarWidgetState extends State<SinksarWidget> {
  List<Map<String, dynamic>> _heroes = [];
  int _currentIndex = 0;
  Timer? _timer;
  bool _isAutoRotating = true;

  @override
  void initState() {
    super.initState();
    _loadHeroes();
    if (_isAutoRotating) _startTimer();
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  void _loadHeroes() async {
    final data = await DBHelper.getAllHeroes();
    if (mounted) {
      setState(() {
        _heroes = data;
        final now = DateTime.now();
        _currentIndex = now.second % (data.isEmpty ? 1 : data.length);
      });
    }
  }

  void _startTimer() {
    _timer?.cancel();
    if (_isAutoRotating) {
      _timer = Timer.periodic(const Duration(seconds: 10), (timer) {
        _nextHero();
      });
    }
  }

  void _nextHero() {
    if (_heroes.isNotEmpty) {
      setState(() {
        _currentIndex = (_currentIndex + 1) % _heroes.length;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    if (_heroes.isEmpty) return const SizedBox.shrink();

    final hero = _heroes[_currentIndex];

    return GestureDetector(
      onTap: () => _showHeroDetails(context, hero),
      child: GlassContainer(
        isWarrior: true,
        padding: const EdgeInsets.all(20),
        width: double.infinity,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                const Icon(Icons.shield, color: Colors.amber, size: 24),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        hero['name'],
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w900,
                          color: Colors.amber,
                          letterSpacing: 1.1,
                        ),
                      ),
                      Text(
                        hero['title'],
                        style: TextStyle(
                          fontSize: 12,
                          color: Colors.amber.withValues(alpha: 0.7),
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),
                IconButton(
                  icon: Icon(_isAutoRotating ? Icons.pause_circle_filled : Icons.play_circle_filled, color: Colors.amber, size: 22),
                  onPressed: () {
                    setState(() {
                      _isAutoRotating = !_isAutoRotating;
                      _startTimer();
                    });
                  },
                  tooltip: _isAutoRotating ? "አውቶማቲክ አቁም" : "አውቶማቲክ አስጀምር",
                ),
                IconButton(
                  icon: const Icon(Icons.skip_next, color: Colors.amber, size: 22),
                  onPressed: () {
                    _nextHero();
                    _startTimer();
                  },
                  tooltip: "ቀጣይ ጀግና",
                ),
              ],
            ),
            const SizedBox(height: 12),
            const Divider(color: Colors.white10),
            const SizedBox(height: 12),
            AnimatedSwitcher(
              duration: const Duration(milliseconds: 500),
              child: Text(
                hero['description'],
                key: ValueKey<int>(_currentIndex),
                style: const TextStyle(
                  fontSize: 14,
                  color: Colors.white70,
                  height: 1.5,
                ),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
            ),
            const SizedBox(height: 12),
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.amber.withValues(alpha: 0.05),
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: Colors.amber.withValues(alpha: 0.2)),
              ),
              child: Row(
                children: [
                   const Icon(Icons.auto_awesome, color: Colors.amber, size: 16),
                   const SizedBox(width: 10),
                   Expanded(
                     child: Text(
                       hero['fact'],
                       style: TextStyle(
                         fontSize: 12,
                         color: Colors.amber.withValues(alpha: 0.9),
                         fontStyle: FontStyle.italic,
                       ),
                       maxLines: 1,
                       overflow: TextOverflow.ellipsis,
                     ),
                   ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _showHeroDetails(BuildContext context, Map<String, dynamic> hero) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder: (context) => Container(
        height: MediaQuery.of(context).size.height * 0.75,
        decoration: const BoxDecoration(
          color: Color(0xFF121212),
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(30),
            topRight: Radius.circular(30),
          ),
          border: Border(top: BorderSide(color: Colors.amber, width: 2)),
        ),
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(32),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: Container(
                  width: 50,
                  height: 4,
                  decoration: BoxDecoration(
                    color: Colors.amber.withValues(alpha: 0.3),
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
              ),
              const SizedBox(height: 30),
              Text(
                hero['name'],
                style: const TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.w900,
                  color: Colors.amber,
                  letterSpacing: 1.5,
                ),
              ),
              Text(
                hero['title'],
                style: TextStyle(
                  fontSize: 16,
                  color: Colors.amber.withValues(alpha: 0.7),
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 24),
              const Divider(color: Colors.white10),
              const SizedBox(height: 24),
              const Text(
                "ታሪካዊ ዳራ",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.white),
              ),
              const SizedBox(height: 12),
              Text(
                hero['description'],
                style: const TextStyle(color: Colors.white70, fontSize: 16, height: 1.6),
              ),
              const SizedBox(height: 24),
              const Text(
                "ዝርዝር ታሪክ",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.white),
              ),
              const SizedBox(height: 12),
              Text(
                hero['details'] ?? "ዝርዝር ታሪክ አልተገኘም።",
                style: const TextStyle(color: Colors.white70, fontSize: 16, height: 1.6),
              ),
              const SizedBox(height: 24),
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Colors.amber.withValues(alpha: 0.05),
                  borderRadius: BorderRadius.circular(15),
                  border: Border.all(color: Colors.amber.withValues(alpha: 0.3)),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Row(
                      children: [
                        Icon(Icons.star, color: Colors.amber, size: 20),
                        SizedBox(width: 10),
                        Text(
                          "የጀግንነት እውነታ",
                          style: TextStyle(color: Colors.amber, fontWeight: FontWeight.bold),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    Text(
                      hero['fact'],
                      style: const TextStyle(color: Colors.white, fontSize: 14, fontStyle: FontStyle.italic, height: 1.5),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 40),
            ],
          ),
        ),
      ),
    );
  }
}
