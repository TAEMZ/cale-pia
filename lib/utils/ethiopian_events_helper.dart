import 'package:abushakir/abushakir.dart';
import 'dart:math';

class EthiopianEventsHelper {
  // Calculate days until a specific Ethiopian date
  static int daysUntil(int targetMonth, int targetDay) {
    EtDatetime now = EtDatetime.now();
    EtDatetime target = EtDatetime(
      year: targetMonth < now.month || (targetMonth == now.month && targetDay < now.day)
          ? now.year + 1
          : now.year,
      month: targetMonth,
      day: targetDay,
    );
    
    DateTime nowGreg = DateTime.now();
    DateTime targetGreg = DateTime.fromMillisecondsSinceEpoch(target.moment);
    
    return targetGreg.difference(nowGreg).inDays;
  }

  // Major Ethiopian Holidays with countdown
  static List<Map<String, dynamic>> getMajorHolidays() {
    return [
      {
        'name': 'እንቁጣጣሽ (አዲስ ዓመት)',
        'englishName': 'Ethiopian New Year',
        'month': 1,
        'day': 1,
        'date': 'መስከረም 1',
        'description': 'Marks the end of the rainy season and the beginning of spring in Ethiopia.',
        'stories': [
          'According to Ethiopian tradition, Enkutatash commemorates the return of the Queen of Sheba from Jerusalem with King Solomon\'s wisdom and gifts.',
          'The Ethiopian Orthodox Church teaches that this day marks the beginning of creation, when God separated light from darkness.',
          'Yellow daisies called "Adey Abeba" bloom naturally across Ethiopia during this time, symbolizing the renewal of creation.',
          'Ancient Ethiopian manuscripts record that Emperor Menelik I, son of Solomon and Sheba, established this as a day of thanksgiving.',
          'Orthodox priests bless water on this day, and families sprinkle it in their homes as a symbol of spiritual cleansing for the new year.',
          'The Ge\'ez calendar, used by the Ethiopian Orthodox Church, is 7-8 years behind the Gregorian calendar, preserving ancient biblical chronology.',
        ]
      },
      {
        'name': 'መስቀል',
        'englishName': 'Finding of the True Cross',
        'month': 1,
        'day': 17,
        'date': 'መስከረም 17',
        'description': 'Commemorates the discovery of the True Cross by Empress Helena in the 4th century.',
        'stories': [
          'Ethiopian Orthodox tradition holds that a piece of the True Cross was brought to Ethiopia by the Aksumite kings and is kept in monasteries.',
          'The Damera bonfire tradition represents Empress Helena\'s use of incense smoke to locate the buried cross in Jerusalem.',
          'According to the Synaxarium, three crosses were found at Golgotha, and the True Cross was identified when it raised a dead man to life.',
          'Ethiopian monks fast for three days before Meskel, following the biblical pattern of fasting before great revelations.',
          'The cross is central to Ethiopian Orthodox theology - believers make the sign of the cross 400 times during the Divine Liturgy.',
          'Ancient Ethiopian tradition teaches that the wood of the cross came from the Tree of Knowledge in Eden, completing God\'s redemptive plan.',
        ]
      },
      {
        'name': 'ገና (ልደት)',
        'englishName': 'Ethiopian Christmas',
        'month': 4,
        'day': 29,
        'date': 'ታህሳስ 29',
        'description': 'Celebrates the birth of Jesus Christ according to the Ethiopian Orthodox calendar.',
        'stories': [
          'Ethiopian Orthodox theology emphasizes Christ\'s dual nature - fully God and fully man - as defined by the Council of Chalcedon.',
          'The 43-day Advent fast before Gena mirrors the biblical 40 days Moses spent on Mount Sinai receiving the Law.',
          'According to Ethiopian tradition, the Magi who visited Christ were Ethiopian kings who followed the star from the East.',
          'The midnight Liturgy on Christmas Eve lasts 3-4 hours, with priests chanting ancient Ge\'ez hymns composed by Saint Yared in the 6th century.',
          'Ethiopian Orthodox Christians believe the Ark of the Covenant, brought by Menelik I, sanctifies their Christmas celebration uniquely.',
          'The Kebra Nagast (Glory of Kings) teaches that Ethiopia was chosen to preserve true Christianity when other nations fell into heresy.',
        ]
      },
      {
        'name': 'ጥምቀት',
        'englishName': 'Epiphany (Timkat)',
        'month': 5,
        'day': 11,
        'date': 'ጥር 11',
        'description': 'Commemorates the baptism of Jesus Christ in the Jordan River.',
        'stories': [
          'The Tabot (replica of the Ark) carried in procession represents God\'s presence dwelling among His people, as in Exodus 25:8.',
          'Ethiopian Orthodox theology teaches that Christ\'s baptism sanctified all water, making it a vehicle of grace in the sacraments.',
          'According to tradition, the Jordan River flowed backwards at Christ\'s baptism, fulfilling Psalm 114:3 - "The sea looked and fled, Jordan turned back."',
          'The three-fold immersion in Timkat represents the Trinity and Christ\'s three days in the tomb before resurrection.',
          'Ancient Ethiopian practice requires baptism by full immersion, following the biblical example of Christ descending into the Jordan.',
          'The blessing of water on Timkat is believed to have healing properties, as Christ\'s baptism transformed water into a means of spiritual rebirth.',
        ]
      },
    ];
  }

  // Ethiopian Orthodox Fasting Periods with detailed information
  static List<Map<String, dynamic>> getFastingPeriods() {
    return [
      {
        'name': 'ጾመ ነነዌ',
        'englishName': 'Fast of Nineveh',
        'duration': 3,
        'significance': 'Commemorates the three-day fast by the people of Nineveh following the preaching of Prophet Jonah.',
        'rules': 'Complete abstinence from all animal products. No food or drink until 3 PM.',
        'stories': [
          'The Book of Jonah (3:5-10) records that even the king of Nineveh fasted in sackcloth, and God saw their repentance and relented from judgment.',
          'Ethiopian Orthodox tradition teaches that this fast demonstrates God\'s mercy extends to all nations, not just Israel.',
          'According to the Synaxarium, the Ninevites included even animals in the fast, showing total submission to God\'s will.',
          'This fast precedes Great Lent by two weeks, preparing believers spiritually for the longer period of fasting ahead.',
          'The three days mirror Christ\'s three days in the tomb, symbolizing death to sin and resurrection to new life.',
          'Ethiopian monks teach that Nineveh\'s repentance proves that sincere fasting can avert divine judgment, as seen in Joel 2:12-14.',
        ]
      },
      {
        'name': 'ጾመ ሁድዴ (ዓቢይ ጾም)',
        'englishName': 'Great Lent',
        'duration': 55,
        'significance': 'The most important fasting period, preparing believers for Easter through prayer, fasting, and almsgiving.',
        'rules': 'Strict vegan diet. One meal per day after 3 PM on weekdays. No animal products, oil, or wine except on Saturdays and Sundays.',
        'stories': [
          'The 55 days represent Christ\'s 40-day fast in the wilderness (Matthew 4:2) plus Holy Week and the pre-Lenten period.',
          'Ethiopian Orthodox theology teaches that fasting subdues the flesh, allowing the spirit to commune more deeply with God.',
          'According to the Didascalia Apostolorum, early Christians fasted during Lent to prepare catechumens for baptism at Easter.',
          'The restriction of oil follows Levitical purity laws, as oil was used for anointing and represents joy, which is suspended during Lent.',
          'Ethiopian tradition holds that Moses fasted 40 days before receiving the Law, Elijah fasted 40 days to Mount Horeb, and Christ fasted 40 days before His ministry.',
          'The Ge\'ez Liturgy during Lent includes special hymns of repentance composed by Saint Yared, Ethiopia\'s greatest hymnographer.',
        ]
      },
      {
        'name': 'ጾመ ሐዋርያት',
        'englishName': 'Fast of the Apostles',
        'duration': 40,
        'significance': 'Honors the 12 Apostles and their missionary work after Pentecost.',
        'rules': 'Vegan diet with some flexibility. Duration varies from 10 to 40 days depending on when Easter falls.',
        'stories': [
          'Acts 13:2-3 records that the early Church fasted before sending out missionaries, establishing this apostolic tradition.',
          'Ethiopian Orthodox teaching emphasizes that the Apostles fasted to receive the Holy Spirit\'s power for their mission.',
          'According to the Synaxarium, this fast honors Saints Peter and Paul, pillars of the Church who both fasted extensively.',
          'The variable length teaches flexibility in fasting - the spirit of devotion matters more than rigid adherence to days.',
          'Ethiopian tradition holds that fasting purifies the body as a temple of the Holy Spirit, as taught in 1 Corinthians 6:19.',
          'This fast ends on the Feast of the Apostles (Hamle 5), when believers celebrate with Doro Wat and other festive foods.',
        ]
      },
      {
        'name': 'ጾመ ፍልሰታ',
        'englishName': 'Fast of the Assumption',
        'duration': 16,
        'significance': 'Prepares believers for the Feast of the Assumption of the Virgin Mary.',
        'rules': 'Vegan diet for 16 days, culminating in the celebration of Mary\'s assumption into heaven.',
        'stories': [
          'Ethiopian Orthodox theology venerates Mary as Theotokos (God-bearer), the highest honor given to any human being.',
          'The Assumption fulfills the promise that the righteous will be raised incorruptible, as Mary\'s body did not see decay.',
          'According to the Synaxarium, the Apostles witnessed Mary\'s assumption, and her tomb was found empty three days later.',
          'This fast honors Mary\'s perpetual virginity and her role as the New Eve who brought salvation through obedience.',
          'Ethiopian tradition teaches that Mary intercedes for fasting believers, as she did at the wedding in Cana (John 2:1-11).',
          'The 16 days represent the biblical pattern of preparation - as Esther fasted before approaching the king to save her people.',
        ]
      },
      {
        'name': 'ጾመ ገሃድ',
        'englishName': 'Advent Fast (Christmas Fast)',
        'duration': 43,
        'significance': 'Preparation for the celebration of Christ\'s birth.',
        'rules': 'Vegan diet for 43 days leading up to Christmas. Similar to Great Lent in strictness.',
        'stories': [
          'The 43 days mirror the 40 days Moses spent on Sinai, plus three days representing the Trinity.',
          'Ethiopian Orthodox teaching emphasizes that fasting prepares the heart to receive Christ, as Mary prepared to receive the Word made flesh.',
          'According to tradition, the Advent fast purifies believers to worthily celebrate the Incarnation - God becoming man.',
          'The strictness of this fast reflects the solemnity of the mystery: the Infinite entering the finite, the Creator becoming creature.',
          'Ethiopian monks teach that fasting during Advent imitates the prophets who longed for the Messiah\'s coming.',
          'The fast breaks at the midnight Liturgy on Christmas Eve, when the faithful receive Communion after weeks of preparation.',
        ]
      },
      {
        'name': 'ጾመ ረቡዕ ዓርብ',
        'englishName': 'Wednesday and Friday Fasting',
        'duration': 52,
        'significance': 'Weekly fasts commemorating the betrayal of Christ (Wednesday) and His crucifixion (Friday).',
        'rules': 'Vegan diet every Wednesday and Friday throughout the year, except during non-fasting seasons.',
        'stories': [
          'The Didache (1st century) commands Christians to fast on Wednesdays and Fridays, distinguishing them from Jewish Monday-Thursday fasts.',
          'Wednesday commemorates Judas\' betrayal for 30 pieces of silver, fulfilling Zechariah 11:12-13.',
          'Friday honors Christ\'s crucifixion at the sixth hour (noon) and His death at the ninth hour (3 PM), as recorded in Mark 15:33-37.',
          'Ethiopian Orthodox theology teaches that weekly fasting maintains constant awareness of Christ\'s sacrifice.',
          'According to tradition, those who faithfully observe Wednesday-Friday fasts will be protected from sudden death and granted time to repent.',
          'The weekly rhythm of fasting sanctifies time itself, making every week a participation in Christ\'s Passion and Resurrection.',
        ]
      },
    ];
  }

  // Historic Ethiopian Days
  static List<Map<String, dynamic>> getHistoricDays() {
    return [
      {
        'name': 'የአድዋ ድል መታሰቢያ',
        'englishName': 'Victory of Adwa',
        'month': 6,
        'day': 23,
        'date': 'የካቲት 23',
        'year': 1896,
        'description': 'Commemorates Ethiopia\'s decisive victory over Italian colonial forces.',
        'stories': [
          'Emperor Menelik II mobilized 100,000 Ethiopian warriors, the largest indigenous African army ever assembled against European colonizers.',
          'Empress Taytu Betul personally led troops and cut off Italian water supplies, demonstrating Ethiopian women\'s crucial role in the victory.',
          'The Battle of Adwa proved that African nations could defeat European military technology through superior strategy and unity.',
          'Ethiopian forces captured 11,000 Italian rifles and 56 artillery pieces, which were displayed in Addis Ababa as symbols of victory.',
          'The victory forced Italy to recognize Ethiopian sovereignty in the Treaty of Addis Ababa, making Ethiopia the only African nation never colonized.',
          'Adwa inspired anti-colonial movements worldwide - Marcus Garvey, Haile Selassie, and pan-African leaders cited it as proof of African capability.',
        ]
      },
      {
        'name': 'የአርበኞች ድል መታሰቢያ',
        'englishName': 'Patriots\' Victory Day',
        'month': 8,
        'day': 27,
        'date': 'ሚያዝያ 27',
        'year': 1941,
        'description': 'Marks the liberation of Ethiopia from Italian occupation.',
        'stories': [
          'Emperor Haile Selassie returned to Addis Ababa exactly five years after his exile, fulfilling his prophecy that Ethiopia would be free.',
          'Ethiopian patriots (Arbegnoch) waged a five-year guerrilla war, refusing to surrender despite facing poison gas and aerial bombardment.',
          'The patriots preserved Ethiopian Orthodox Christianity during occupation, hiding church treasures and continuing secret worship.',
          'Haile Selassie\'s 1936 League of Nations speech warned that Ethiopia\'s fate would be the world\'s fate - World War II proved him right.',
          'The liberation demonstrated that fascism could be defeated through resistance, inspiring Allied forces during World War II.',
          'Patriots\' Day honors the Arbegnoch who died defending Ethiopian independence, preserving the nation\'s 3,000-year sovereignty.',
        ]
      },
      {
        'name': 'ግንቦት 20',
        'englishName': 'Downfall of the Derg',
        'month': 9,
        'day': 20,
        'date': 'ግንቦት 20',
        'year': 1991,
        'description': 'Commemorates the end of the military dictatorship.',
        'stories': [
          'The Derg regime (1974-1991) imposed communist ideology that contradicted Ethiopia\'s ancient Christian monarchy tradition.',
          'During the Red Terror (1977-1978), thousands of Ethiopians were killed for opposing the Derg\'s atheistic policies.',
          'The Ethiopian Orthodox Church was persecuted under the Derg, with monasteries closed and Patriarch Abuna Theophilos murdered.',
          'The fall of the Derg allowed religious freedom to return, and churches that had been converted to warehouses were reconsecrated.',
          'May 28, 1991 marked the end of Africa\'s longest-running communist regime and the restoration of religious liberty.',
          'This day represents the Ethiopian people\'s resilience in preserving their faith despite 17 years of state-sponsored atheism.',
        ]
      },
    ];
  }

  // Get a random story for a specific event (changes randomly)
  static String getRandomStory(List<String> stories) {
    if (stories.isEmpty) return '';
    final random = Random();
    return stories[random.nextInt(stories.length)];
  }
}
