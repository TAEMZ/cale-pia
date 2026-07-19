import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../utils/ethiopian_date_helper.dart';
import '../widgets/glass_container.dart';

class ConverterScreen extends StatefulWidget {
  const ConverterScreen({super.key});

  @override
  State<ConverterScreen> createState() => _ConverterScreenState();
}

class _ConverterScreenState extends State<ConverterScreen> {
  DateTime _selectedGregDate = DateTime.now();
  String _convertedEthDate = "";
  final TextEditingController _dateController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _dateController.text = _formatDate(_selectedGregDate);
    _convert();
  }

  void _convert() {
    setState(() {
      _convertedEthDate = EthiopianDateHelper.gregorianToEthiopian(_selectedGregDate);
    });
  }

  String _formatDate(DateTime date) {
    return "${date.day.toString().padLeft(2, '0')}/${date.month.toString().padLeft(2, '0')}/${date.year}";
  }

  void _onTextChanged(String value) {
    if (value.length == 10) {
      try {
        final parts = value.split('/');
        final day = int.parse(parts[0]);
        final month = int.parse(parts[1]);
        final year = int.parse(parts[2]);
        final newDate = DateTime(year, month, day);
        setState(() {
          _selectedGregDate = newDate;
        });
        _convert();
      } catch (e) {
        // Handle invalid date
      }
    }
  }

  Future<void> _selectDate(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: _selectedGregDate,
      firstDate: DateTime(1900),
      lastDate: DateTime(2100),
      builder: (context, child) {
        return Theme(
          data: ThemeData.dark().copyWith(
            colorScheme: const ColorScheme.dark(
              primary: Colors.amber,
              onPrimary: Colors.black,
              surface: Color(0xFF1A1A1A),
              onSurface: Colors.white,
            ),
          ),
          child: child!,
        );
      },
    );
    if (picked != null && picked != _selectedGregDate) {
      setState(() {
        _selectedGregDate = picked;
        _dateController.text = _formatDate(picked);
      });
      _convert();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        title: const Text("የቀን መለወጫ", style: TextStyle(fontWeight: FontWeight.bold, color: Colors.amber)),
        backgroundColor: Colors.transparent,
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.amber),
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
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  "የፈረንጆች ቀን (Gregorian)",
                  style: TextStyle(fontSize: 14, color: Colors.amber, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 12),
                GlassContainer(
                  isWarrior: true,
                  padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
                  child: Row(
                    children: [
                      Expanded(
                        child: TextField(
                          controller: _dateController,
                          keyboardType: TextInputType.number,
                          onChanged: _onTextChanged,
                          style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold, letterSpacing: 2, color: Colors.white),
                          decoration: const InputDecoration(
                            border: InputBorder.none,
                            hintText: "DD/MM/YYYY",
                            hintStyle: TextStyle(color: Colors.white24),
                          ),
                          inputFormatters: [
                            DateInputFormatter(),
                          ],
                        ),
                      ),
                      IconButton(
                        icon: const Icon(Icons.calendar_today, color: Colors.amber),
                        onPressed: () => _selectDate(context),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 40),
                Center(
                  child: Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: Colors.amber.withValues(alpha: 0.1),
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(Icons.keyboard_double_arrow_down, color: Colors.amber, size: 32),
                  ),
                ),
                const SizedBox(height: 40),
                const Text(
                  "የኢትዮጵያ ቀን (Ethiopian)",
                  style: TextStyle(fontSize: 14, color: Colors.amber, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 12),
                GlassContainer(
                  isWarrior: true,
                  padding: const EdgeInsets.all(30),
                  child: Center(
                    child: Text(
                      _convertedEthDate,
                      style: const TextStyle(
                        fontSize: 24, 
                        fontWeight: FontWeight.bold, 
                        color: Colors.amber,
                        height: 1.5
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ),
                ),
                const SizedBox(height: 40),
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.amber.withValues(alpha: 0.05),
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: Colors.amber.withValues(alpha: 0.2)),
                  ),
                  child: Row(
                    children: [
                      const Icon(Icons.info_outline, color: Colors.amber, size: 18),
                      const SizedBox(width: 12),
                      const Expanded(
                        child: Text(
                          "ቀኑን በቁጥር ብቻ መተየብ ይችላሉ፤ '/' ምልክቱ በራሱ ይገባል።",
                          style: TextStyle(color: Colors.white70, fontSize: 13),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class DateInputFormatter extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(TextEditingValue oldValue, TextEditingValue newValue) {
    var text = newValue.text;

    if (newValue.selection.baseOffset < oldValue.selection.baseOffset) {
      return newValue;
    }

    var buffer = StringBuffer();
    for (int i = 0; i < text.length; i++) {
      if (RegExp(r'\d').hasMatch(text[i])) {
        buffer.write(text[i]);
        var nonDashLength = buffer.length;
        if (nonDashLength == 2 || nonDashLength == 4) {
          if (i < text.length - 1 && text[i + 1] == '/') {
            // keep existing slash
          } else {
            buffer.write('/');
          }
        }
      }
    }

    var string = buffer.toString();
    return newValue.copyWith(
      text: string,
      selection: TextSelection.collapsed(offset: string.length),
    );
  }
}
