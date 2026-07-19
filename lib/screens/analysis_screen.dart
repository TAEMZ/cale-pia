import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/note_provider.dart';

class AnalysisScreen extends StatelessWidget {
  const AnalysisScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final noteProv = context.watch<NoteProvider>();
    final allNotes = noteProv.notes;
    final doneCount = allNotes.where((n) => n['isDone'] == 1).length;
    final totalCount = allNotes.length;
    final rate = totalCount == 0 ? 0.0 : doneCount / totalCount;

    return Scaffold(
      appBar: AppBar(
        title: const Text("የህይወት ትንታኔ", style: TextStyle(fontWeight: FontWeight.bold)),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "የእቅዶች አፈጻጸም",
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.amber),
            ),
            const SizedBox(height: 30),
            _buildStatCard("ጠቅላላ እቅዶች", "$totalCount", Colors.white),
            const SizedBox(height: 15),
            _buildStatCard("የተከናወኑ", "$doneCount", Colors.greenAccent),
            const SizedBox(height: 15),
            _buildStatCard("ያልተሰሩ", "${totalCount - doneCount}", Colors.redAccent),
            const SizedBox(height: 40),
            const Text(
              "የውጤታማነት ግስጋሴ",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            Stack(
              children: [
                Container(
                  height: 30,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: Colors.grey[900],
                    borderRadius: BorderRadius.circular(15),
                  ),
                ),
                FractionallySizedBox(
                  widthFactor: rate,
                  child: Container(
                    height: 30,
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(colors: [Colors.red, Colors.amber]),
                      borderRadius: BorderRadius.circular(15),
                    ),
                  ),
                ),
                Positioned.fill(
                  child: Center(
                    child: Text(
                      "${(rate * 100).toStringAsFixed(1)}%",
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStatCard(String label, String value, Color valueColor) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
      decoration: BoxDecoration(
        color: Colors.grey[900],
        borderRadius: BorderRadius.circular(10),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: const TextStyle(fontSize: 16, color: Colors.grey)),
          Text(value, style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: valueColor)),
        ],
      ),
    );
  }
}
