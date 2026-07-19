import 'package:flutter/material.dart';
import '../utils/ethiopian_bible_verses.dart';
import 'glass_container.dart';

class DailyVerseWidget extends StatelessWidget {
  const DailyVerseWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final verse = EthiopianBibleVerses.getVerseOfDay();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          "የዕለቱ ቃል",
          style: TextStyle(
            fontSize: 20, 
            fontWeight: FontWeight.bold, 
            color: Colors.amber
          ),
        ),
        const SizedBox(height: 10),
        Stack(
          children: [
            GlassContainer(
              padding: const EdgeInsets.all(24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    verse['geez']!,
                    style: const TextStyle(
                      fontSize: 19,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                      height: 1.4,
                    ),
                  ),
                  const SizedBox(height: 16),
                  Text(
                    verse['amharic']!,
                    style: TextStyle(
                      fontSize: 16,
                      color: Colors.grey[400],
                      height: 1.6,
                    ),
                  ),
                  const SizedBox(height: 20),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      IconButton(
                        icon: const Icon(Icons.share_outlined, color: Colors.amber, size: 20),
                        onPressed: () {
                          // TODO: Implement share
                        },
                      ),
                      Text(
                        verse['reference']!,
                        style: const TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                          color: Colors.amber,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            // Subtle decorative corner
            Positioned(
              top: 0,
              right: 0,
              child: CustomPaint(
                size: const Size(40, 40),
                painter: GeezPatternPainter(),
              ),
            ),
          ],
        ),
      ],
    );
  }
}

class GeezPatternPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.amber.withValues(alpha: 0.2)
      ..strokeWidth = 2
      ..style = PaintingStyle.stroke;

    final path = Path();
    // A simple geometric cross-like pattern common in Ethiopian art
    path.moveTo(size.width, 0);
    path.lineTo(size.width - 20, 0);
    path.lineTo(size.width, 20);
    path.close();
    
    path.moveTo(size.width - 10, 5);
    path.lineTo(size.width - 5, 10);
    
    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
