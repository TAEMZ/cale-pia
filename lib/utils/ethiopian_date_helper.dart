import 'package:abushakir/abushakir.dart';

class EthiopianDateHelper {
  static final List<String> amharicMonths = [
    'መስከረም', 'ጥቅምት', 'ህዳር', 'ታህሳስ', 'ጥር', 'የካቲት',
    'መጋቢት', 'ሚያዝያ', 'ግንቦት', 'ሰኔ', 'ሐምሌ', 'ነሐሴ', 'ጳጉሜ'
  ];

  static final List<String> amharicDays = [
    'ሰኞ', 'ማክሰኞ', 'ረቡዕ', 'ሐሙስ', 'አርብ', 'ቅዳሜ', 'እሁድ'
  ];

  static EtDatetime get now => EtDatetime.now();

  static String toGeez(int number) {
    const geezNumbers = ['', '፩', '፪', '፫', '፬', '፭', '፮', '፯', '፰', '፱'];
    const geezTens = ['', '፲', '፳', '፴', '፵', '፶', '፷', '፸', '፹', '፺'];
    const geezHundreds = '፻';
    const geezThousands = '፼';

    if (number <= 0) return number.toString();
    
    String result = "";
    
    if (number >= 10000) return number.toString(); // Fallback

    // Thousands
    if (number >= 1000) {
      int thousands = number ~/ 1000;
      result += (thousands > 1 ? toGeez(thousands) : '') + geezThousands;
      number %= 1000;
    }

    // Hundreds
    if (number >= 100) {
      int hundreds = number ~/ 100;
      result += (hundreds > 1 ? toGeez(hundreds) : '') + geezHundreds;
      number %= 100;
    }

    // Tens and Units
    if (number >= 10) {
      int tens = number ~/ 10;
      result += geezTens[tens];
      number %= 10;
    }
    
    if (number > 0) {
      result += geezNumbers[number];
    }

    return result;
  }

  static String formatNumber(int number, bool useGeez) {
    return useGeez ? toGeez(number) : number.toString();
  }

  static String getFullDateAmharic(EtDatetime date) {
    return "${amharicMonths[date.month - 1]} ${toGeez(date.day)}፣ ${date.year}";
  }

  static Duration timeUntilNewYear() {
    EtDatetime current = EtDatetime.now();
    EtDatetime nextYear = EtDatetime(year: current.year + 1, month: 1, day: 1);
    DateTime currentGreg = DateTime.now();
    DateTime nextYearGreg = DateTime.fromMillisecondsSinceEpoch(nextYear.moment);
    return nextYearGreg.difference(currentGreg);
  }

  static double getYearProgress() {
    EtDatetime current = EtDatetime.now();
    int totalDays = (current.year % 4 == 3) ? 366 : 365;
    
    int daysPassed = 0;
    for (int i = 1; i < current.month; i++) {
      daysPassed += (i == 13) ? ((current.year % 4 == 3) ? 6 : 5) : 30;
    }
    daysPassed += current.day;
    
    return daysPassed / totalDays;
  }

  static List<Map<String, String>> getMajorHolidays(int year) {
    return [
      {'name': 'እንቁጣጣሽ (አዲስ ዓመት)', 'date': 'መስከረም 1'},
      {'name': 'መስቀል', 'date': 'መስከረም 17'},
      {'name': 'ገና (ልደት)', 'date': 'ታህሳስ 29'},
      {'name': 'ጥምቀት', 'date': 'ጥር 11'},
      {'name': 'የአድዋ ድል መታሰቢያ', 'date': 'የካቲት 23'},
      {'name': 'የሰራተኞች ቀን', 'date': 'ሚያዝያ 23'},
      {'name': 'የአርበኞች ድል መታሰቢያ', 'date': 'ሚያዝያ 27'},
      {'name': 'ግንቦት 20', 'date': 'ግንቦት 20'},
    ];
  }

  static String gregorianToEthiopian(DateTime date) {
    EtDatetime etDate = EtDatetime.fromMillisecondsSinceEpoch(date.millisecondsSinceEpoch);
    return "${amharicMonths[etDate.month - 1]} ${etDate.day}፣ ${etDate.year}";
  }

  static DateTime ethiopianToGregorian(int year, int month, int day) {
    EtDatetime etDate = EtDatetime(year: year, month: month, day: day);
    return DateTime.fromMillisecondsSinceEpoch(etDate.moment);
  }
}
