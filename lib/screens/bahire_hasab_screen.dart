import 'package:abushakir/abushakir.dart';
import 'package:flutter/material.dart';
import '../utils/bahire_hasab_helper.dart';
import '../widgets/glass_container.dart';

class BahireHasabScreen extends StatefulWidget {
  const BahireHasabScreen({super.key});

  @override
  State<BahireHasabScreen> createState() => _BahireHasabScreenState();
}

class _BahireHasabScreenState extends State<BahireHasabScreen> {
  int _selectedYear = 2017;
  bool _showDetails = false;

  // New Explorer State
  int _expDay = 1;
  int _expMonth = 1;
  int _expYear = 2016;
  String _expResultDay = "";
  String _expResultFeast = "";

  @override
  void initState() {
    super.initState();
    _calculateExplorer();
  }

  void _calculateExplorer() {
    try {
      final etc = ETC(year: _expYear, month: _expMonth, day: _expDay);
      final bh = BahireHasab(year: _expYear);
      
      // Get Weekday (etc.monthDays() returns an Iterable)
      final monthDaysList = etc.monthDays(weekDayName: true).toList();
      final currentDayInfo = monthDaysList[_expDay - 1];
      final weekdayName = currentDayInfo[3].toString();
      
      // Check for feasts
      String feasts = "";
      
      // Special check for Timket (Fixed: Ter 11)
      if (_expMonth == 5 && _expDay == 11) {
        feasts = "ጥምቀት";
      } else {
        final allFeasts = bh.allAtswamat;
        for (var f in allFeasts) {
          if (f['day']['month'] == etc.monthName && f['day']['date'] == _expDay) {
            feasts = f['beal'];
            break;
          }
        }
      }

      setState(() {
        _expResultDay = weekdayName;
        _expResultFeast = feasts;
      });
    } catch (e) {
      setState(() {
        _expResultDay = "ስህተት";
        _expResultFeast = "";
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final helper = BahireHasabHelper(_selectedYear);
    final technical = helper.calculateTechnicalValues();
    final feasts = helper.getMovableFeasts();

    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        title: const Text("ባሕረ ሐሳብ", style: TextStyle(fontWeight: FontWeight.bold, color: Colors.amber)),
        backgroundColor: Colors.transparent,
        elevation: 0,
        actions: [
          IconButton(
            icon: const Icon(Icons.help_outline, color: Colors.amber),
            onPressed: () => _showHelpDialog(context),
          ),
        ],
      ),
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          color: Colors.black,
          image: DecorationImage(
            image: AssetImage('assets/adwa_hero_bg.png'),
            fit: BoxFit.cover,
            colorFilter: ColorFilter.mode(
              Colors.black87,
              BlendMode.darken,
            ),
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              Expanded(
                child: ListView(
                  padding: const EdgeInsets.all(20),
                  children: [
                    const Text(
                      "ታሪካዊ የዕለታት መርማሪ (Explorer)",
                      style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.amber),
                    ),
                    const SizedBox(height: 12),
                    _buildExplorerSection(),
                    const SizedBox(height: 30),
                    const Divider(color: Colors.white24),
                    const SizedBox(height: 30),
                    _buildYearSelector(),
                    const SizedBox(height: 20),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text(
                          "የዘመኑ ቴክኒካዊ ቀመር",
                          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.white70),
                        ),
                        TextButton(
                          onPressed: () => setState(() => _showDetails = !_showDetails),
                          child: Text(_showDetails ? "አሳንስ" : "ዝርዝር አሳይ", style: const TextStyle(color: Colors.amber)),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    _buildMathSection(technical),
                    const SizedBox(height: 30),
                    const Text(
                      "ተንቀሳቃሽ በዓላትና አጽዋማት",
                      style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.white70),
                    ),
                    const SizedBox(height: 15),
                    ...feasts.map((f) => _buildFeastItem(f['name']!, f['date']!)),
                    const SizedBox(height: 40),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildExplorerSection() {
    return GlassContainer(
      isWarrior: true,
      padding: const EdgeInsets.all(20),
      child: Column(
        children: [
          Row(
            children: [
              _buildExplorerField("ቀን", _expDay, (val) {
                setState(() => _expDay = val);
                _calculateExplorer();
              }, 30),
              const SizedBox(width: 10),
              _buildExplorerField("ወር", _expMonth, (val) {
                setState(() => _expMonth = val);
                _calculateExplorer();
              }, 13),
              const SizedBox(width: 10),
              Expanded(
                child: _buildExplorerField("ዓ.ም", _expYear, (val) {
                  setState(() => _expYear = val);
                  _calculateExplorer();
                }, 9999, isYear: true),
              ),
            ],
          ),
          const SizedBox(height: 20),
          const Divider(color: Colors.white10),
          const SizedBox(height: 15),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text("የዕለቱ ስም፡", style: TextStyle(color: Colors.grey)),
              Text(_expResultDay, style: const TextStyle(color: Colors.amber, fontWeight: FontWeight.bold, fontSize: 18)),
            ],
          ),
          if (_expResultFeast.isNotEmpty) ...[
            const SizedBox(height: 10),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text("በዓል/ጾም፡", style: TextStyle(color: Colors.grey)),
                Text(_expResultFeast, style: const TextStyle(color: Colors.redAccent, fontWeight: FontWeight.bold, fontSize: 16)),
              ],
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildExplorerField(String label, dynamic value, Function(dynamic) onChanged, int max, {bool isYear = false}) {
    if (isYear) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label, style: const TextStyle(color: Colors.grey, fontSize: 12)),
          const SizedBox(height: 4),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.05),
              borderRadius: BorderRadius.circular(8),
            ),
            child: TextField(
              keyboardType: TextInputType.number,
              style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 14),
              decoration: const InputDecoration(border: InputBorder.none, isDense: true),
              onChanged: (val) {
                final y = int.tryParse(val);
                if (y != null && y > 0 && y < 10000) onChanged(y);
              },
              controller: TextEditingController(text: value.toString())..selection = TextSelection.fromPosition(TextPosition(offset: value.toString().length)),
            ),
          ),
        ],
      );
    }
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: const TextStyle(color: Colors.grey, fontSize: 12)),
        const SizedBox(height: 4),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 8),
          decoration: BoxDecoration(
            color: Colors.white.withValues(alpha: 0.05),
            borderRadius: BorderRadius.circular(8),
          ),
          child: DropdownButton<int>(
            value: value as int,
            underline: Container(),
            dropdownColor: Colors.grey[900],
            style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
            onChanged: (val) => onChanged(val!),
            items: List.generate(max, (index) => index + 1).map((e) => DropdownMenuItem(value: e, child: Text("$e"))).toList(),
          ),
        ),
      ],
    );
  }

  Widget _buildYearSelector() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          const Text("የዓመቱ በዓላት ሰሌዳ", style: TextStyle(color: Colors.white70, fontSize: 16)),
          DropdownButton<int>(
            value: _selectedYear,
            dropdownColor: Colors.grey[900],
            underline: Container(),
            style: const TextStyle(color: Colors.amber, fontSize: 18, fontWeight: FontWeight.bold),
            onChanged: (val) {
              setState(() {
                _selectedYear = val!;
              });
            },
            items: [2014, 2015, 2016, 2017, 2018, 2019, 2020].map((int value) {
              return DropdownMenuItem<int>(
                value: value,
                child: Text("$value ዓ.ም"),
              );
            }).toList(),
          ),
        ],
      ),
    );
  }

  void _showHelpDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: const Color(0xFF1A1A1A),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20), side: const BorderSide(color: Colors.amber, width: 1)),
        title: const Row(
          children: [
            Icon(Icons.auto_stories, color: Colors.amber),
            SizedBox(width: 12),
            Text("የባሕረ ሐሳብ ጥበብ", style: TextStyle(color: Colors.amber, fontWeight: FontWeight.bold)),
          ],
        ),
        content: const SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                "ባሕረ ሐሳብ 'የሐሳብ ባሕር' ማለት ሲሆን፣ ተንቀሳቃሽ በዓላትና አጽዋማት በየዓመቱ የሚውሉበትን ቀን ለማግኘት የሚረዳ ጥንታዊ ቀመር ነው።",
                style: TextStyle(color: Colors.white, height: 1.5, fontSize: 14),
              ),
              SizedBox(height: 20),
              Text("መሰረታዊ ስሌቶች", style: TextStyle(color: Colors.amber, fontWeight: FontWeight.bold, fontSize: 15)),
              SizedBox(height: 8),
              Text("• አመተ ዓለም፡ ከአዳም መፈጠር ጀምሮ ያለው ዘመን (አመተ ምሕረት + 5500)።", style: TextStyle(color: Colors.white60, fontSize: 13)),
              Text("• ወንበር፡ የ19 ዓመት የጨረቃ ዑደት ውስጥ የዓመቱ ተራ ቁጥር።", style: TextStyle(color: Colors.white60, fontSize: 13)),
              Text("• አበቅቴ፡ በፀሐይና በጨረቃ ዓመታት መካከል ያለው ልዩነት።", style: TextStyle(color: Colors.white60, fontSize: 13)),
              SizedBox(height: 20),
              Text("ታሪካዊ መርማሪ (Explorer)", style: TextStyle(color: Colors.amber, fontWeight: FontWeight.bold, fontSize: 15)),
              SizedBox(height: 8),
              Text("በዚህ ክፍል ማንኛውንም ቀን (ልደትን ወይም ታሪካዊ ክስተትን) በመምረጥ ዕለቱ ምን እንደነበርና ምን በዓል እንደሚውልበት ማወቅ ይችላሉ።", style: TextStyle(color: Colors.white60, fontSize: 13)),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("ተረዳሁ", style: TextStyle(color: Colors.amber, fontWeight: FontWeight.bold)),
          ),
        ],
      ),
    );
  }

  Widget _buildMathSection(Map<String, dynamic> data) {
    return GlassContainer(
      isWarrior: true,
      padding: const EdgeInsets.all(20),
      child: Column(
        children: [
          _buildMathRow("ወንጌላዊ (Evangelist)", "${data['evangelist']}"),
          const Divider(color: Colors.white10),
          _buildMathRow("ወንበር (Wenber)", "${data['wenber']}"),
          const Divider(color: Colors.white10),
          _buildMathRow("አበቅቴ (Abekte)", "${data['abekte']}"),
          const Divider(color: Colors.white10),
          _buildMathRow("መጥቅዕ (Metkih)", "${data['metkih']}"),
          if (_showDetails) ...[
            const Divider(color: Colors.white10),
            _buildMathRow("አመተ ዓለም (Amete Alem)", "${data['ameteAlem']}"),
          ],
        ],
      ),
    );
  }

  Widget _buildMathRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: const TextStyle(color: Colors.grey, fontSize: 13)),
          Text(value, style: const TextStyle(color: Colors.amber, fontWeight: FontWeight.bold, fontSize: 16)),
        ],
      ),
    );
  }

  Widget _buildFeastItem(String name, String date) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      child: GlassContainer(
        isWarrior: true,
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(name, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
            Text(date, style: const TextStyle(color: Colors.amber)),
          ],
        ),
      ),
    );
  }
}
