import 'package:abushakir/abushakir.dart';

class BahireHasabHelper {
  final int ethiopianYear;
  late BahireHasab jh;

  BahireHasabHelper(this.ethiopianYear) {
    jh = BahireHasab(year: ethiopianYear);
  }

  Map<String, dynamic> calculateTechnicalValues() {
    return {
      "ameteAlem": jh.ameteAlem,
      "evangelist": jh.getEvangelist(returnName: true),
      "wenber": jh.wenber,
      "abekte": jh.abekte,
      "metkih": jh.metkih,
    };
  }

  List<Map<String, String>> getMovableFeasts() {
    // Exact keys from abushakir 1.0.0 src/utils/constants.dart
    final holidays = [
      "ነነዌ", "ዓቢይ ጾም", "ደብረ ዘይት", "ሆሣዕና", "ስቅለት", "ትንሳኤ", "ርክበ ካህናት", "ዕርገት", "ጰራቅሊጦስ", "ጾመ ሐዋርያት", "ጾመ ድህነት"
    ];

    return holidays.map((name) {
      final date = jh.getSingleBealOrTsom(name);
      return {
        "name": name,
        "date": date != null ? "${date['month']} ${date['date']}" : "N/A"
      };
    }).toList();
  }
}
