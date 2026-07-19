import 'db_helper.dart';

class EthiopianBibleVerses {
  // Ethiopian Orthodox Tewahedo Bible verses in Amharic and Ge'ez
  static List<Map<String, String>> getDailyVerses() {
    return [
      {
        'reference': 'መዝሙረ ዳዊት 23:1',
        'geez': 'እግዚአብሔር መሥተጋድልየ ወኢይኀጥኣኒ።',
        'amharic': 'እግዚአብሔር እረኛዬ ነው፤ የሚያስጎድለኝ ነገር የለም።',
        'english': 'Psalm 23:1 - The Lord is my shepherd; I shall not want.'
      },
      {
        'reference': 'ዮሐንስ 3:16',
        'geez': 'እስመ፡ ከመዝ፡ አፍቀረ፡ እግዚአብሔር፡ ለዓለም፡ ከመ፡ ወሀቦ፡ ወልዶ፡ አሐዱ።',
        'amharic': 'እግዚአብሔር ዓለምን በጣም ስለ ወደዳት ያንን አንድ የሆነውን ልጁን ሰጠ።',
        'english': 'John 3:16 - For God so loved the world that He gave His only begotten Son.'
      },
      {
        'reference': 'መዝሙረ ዳዊት 46:1',
        'geez': 'እግዚአብሔር መዕቀበነ ወኀይልነ ወመድኀኒነ በምንዳቤ።',
        'amharic': 'እግዚአብሔር መሸሸጊያችንና ኃይላችን ነው፤ በችግር ጊዜ ሁሌም የሚረዳ ነው።',
        'english': 'Psalm 46:1 - God is our refuge and strength, a very present help in trouble.'
      },
      {
        'reference': 'ምሳሌ 3:5-6',
        'geez': 'ተወከል፡ ለእግዚአብሔር፡ በኵሉ፡ ልብከ፡ ወኢትትአመን፡ በልበ፡ ልብከ።',
        'amharic': 'በልብህ ሁሉ በእግዚአብሔር ተማመን፤ በራስህ ማስተዋል አትታመን።',
        'english': 'Proverbs 3:5-6 - Trust in the Lord with all your heart, and lean not on your own understanding.'
      },
      {
        'reference': 'ማቴዎስ 6:33',
        'geez': 'ወአንትሙኒ፡ ኅለዩ፡ ቀዳሚ፡ መንግሥተ፡ እግዚአብሔር፡ ወጽድቆ።',
        'amharic': 'አንተም በመጀመሪያ የእግዚአብሔርን መንግሥት እና ጽድቁን ፈልግ።',
        'english': 'Matthew 6:33 - But seek first the kingdom of God and His righteousness.'
      },
      {
        'reference': 'መዝሙረ ዳዊት 121:1-2',
        'geez': 'አልዐልኩ፡ አዕይንትየ፡ ኀበ፡ አድባር፡ እምኀበ፡ ይመጽእ፡ ረድኤትየ።',
        'amharic': 'ዓይኔን ወደ ተራሮች አነሳለሁ፤ እርዳታዬ ከየት ይመጣል? እርዳታዬ ሰማይንና ምድርን ከፈጠረው እግዚአብሔር ነው።',
        'english': 'Psalm 121:1-2 - I will lift up my eyes to the hills—From whence comes my help?'
      },
      {
        'reference': 'ፊልጵስዩስ 4:13',
        'geez': 'ኵሎ፡ እክል፡ በዘ፡ ያጸንዐኒ፡ በክርስቶስ።',
        'amharic': 'የሚያጠንቀረኝን በክርስቶስ ሁሉን ነገር እችላለሁ።',
        'english': 'Philippians 4:13 - I can do all things through Christ who strengthens me.'
      },
      {
        'reference': 'ዮሐንስ 14:6',
        'geez': 'አነ፡ ውእቱ፡ ፍኖት፡ ወሥርዓት፡ ወሕይወት።',
        'amharic': 'እኔ መንገድ፣ እውነት እና ሕይወት ነኝ።',
        'english': 'John 14:6 - I am the way, the truth, and the life.'
      },
      {
        'reference': 'መዝሙረ ዳዊት 27:1',
        'geez': 'እግዚአብሔር፡ ብርሃንየ፡ ወመድኀኒየ፡ እምኀበ፡ እፈርህ።',
        'amharic': 'እግዚአብሔር ብርሃኔና መድኀኒቴ ነው፤ ከማን እፈራለሁ?',
        'english': 'Psalm 27:1 - The Lord is my light and my salvation; whom shall I fear?'
      },
      {
        'reference': 'ሮሜ 8:28',
        'geez': 'ወንኤምር፡ ከመ፡ ለእለ፡ ያፈቅርዎ፡ ለእግዚአብሔር፡ ኵሉ፡ ይረድእ፡ ለሠናይ።',
        'amharic': 'እግዚአብሔርን ለሚወዱ ሁሉ ነገር ለበጎ እንደሚሆን እናውቃለን።',
        'english': 'Romans 8:28 - And we know that all things work together for good to those who love God.'
      },
      {
        'reference': 'ኢሳይያስ 41:10',
        'geez': 'ኢትፍራህ፡ እስመ፡ ምስሌከ፡ አነ፡ ወኢትደንግጽ፡ እስመ፡ አነ፡ አምላክከ።',
        'amharic': 'አትፍራ፤ እኔ ከአንተ ጋር ነኝ፤ አትደንግጥ፤ እኔ አምላክህ ነኝ።',
        'english': 'Isaiah 41:10 - Fear not, for I am with you; be not dismayed, for I am your God.'
      },
      {
        'reference': 'ዮሐንስ 1:1',
        'geez': 'በቀዳሚ፡ ሀሎ፡ ቃል፡ ወቃል፡ ሀሎ፡ ኀበ፡ እግዚአብሔር፡ ወእግዚአብሔር፡ ውእቱ፡ ቃል።',
        'amharic': 'መጀመሪያ ላይ ቃል ነበረ፤ ቃልም ከእግዚአብሔር ጋር ነበረ፤ ቃልም እግዚአብሔር ነበረ።',
        'english': 'John 1:1 - In the beginning was the Word, and the Word was with God, and the Word was God.'
      },
      {
        'reference': 'መዝሙረ ዳዊት 91:1-2',
        'geez': 'ዘይነብር፡ በረድኤተ፡ መልዕልት፡ በጽላሎተ፡ አምላከ፡ ሰማይ፡ የኀድር።',
        'amharic': 'በልዑል መሸሸጊያ ውስጥ የሚኖር በሁሉ ቻይ ጥላ ስር ይቆያል።',
        'english': 'Psalm 91:1-2 - He who dwells in the secret place of the Most High shall abide under the shadow of the Almighty.'
      },
      {
        'reference': '1 ቆሮንቶስ 13:13',
        'geez': 'ይእዜኒ፡ ይነብሩ፡ እሉ፡ ሠላስቱ፡ ሃይማኖት፡ ተስፋ፡ ወፍቅር፡ ወዘይዐቢ፡ እምኔሆሙ፡ ፍቅር።',
        'amharic': 'አሁን እነዚህ ሦስቱ ይኖራሉ፤ እምነት፣ ተስፋ እና ፍቅር፤ ከእነዚህም የሚበልጠው ፍቅር ነው።',
        'english': '1 Corinthians 13:13 - And now abide faith, hope, love, these three; but the greatest of these is love.'
      },
      {
        'reference': 'ምሳሌ 16:3',
        'geez': 'ግለጽ፡ ለእግዚአብሔር፡ ግብረከ፡ ወይጸንዑ፡ አሳቢከ።',
        'amharic': 'ሥራህን ለእግዚአብሔር አሳውቅ፤ ሐሳብህም ይጸናል።',
        'english': 'Proverbs 16:3 - Commit your works to the Lord, and your thoughts will be established.'
      },
      {
        'reference': 'ማቴዎስ 11:28',
        'geez': 'ንዑ፡ ኀቤየ፡ ኵልክሙ፡ እለ፡ ትሰቃዩ፡ ወትጸዐኑ፡ ወአነ፡ አሪኅክሙ።',
        'amharic': 'ደክማችሁ የተጫናችሁ ሁላችሁ ወደ እኔ ኑ፤ እኔም እያርፋችኋለሁ።',
        'english': 'Matthew 11:28 - Come to Me, all you who labor and are heavy laden, and I will give you rest.'
      },
      {
        'reference': 'መዝሙረ ዳዊት 37:4',
        'geez': 'ተፈሣሕ፡ በእግዚአብሔር፡ ወይሁበከ፡ ለሐሳበ፡ ልብከ።',
        'amharic': 'በእግዚአብሔር ደስ ይበልህ፤ የልብህን ምኞት ይሰጥሃል።',
        'english': 'Psalm 37:4 - Delight yourself also in the Lord, and He shall give you the desires of your heart.'
      },
      {
        'reference': 'ያዕቆብ 1:5',
        'geez': 'ወእመሰ፡ ይነድር፡ አሐዱ፡ እምኔክሙ፡ ጥበበ፡ ይስአል፡ እምኀበ፡ እግዚአብሔር።',
        'amharic': 'ከእናንተ አንዱ ጥበብ የሚያስፈልገው ከሆነ ከእግዚአብሔር ይጠይቅ።',
        'english': 'James 1:5 - If any of you lacks wisdom, let him ask of God.'
      },
      {
        'reference': 'ዮሐንስ 15:5',
        'geez': 'አነ፡ ውእቱ፡ ወይን፡ ወአንتሙ፡ አርዕስት፡ ዘይነብር፡ ውስቴተ፡ ወአነ፡ ውስቴቱ።',
        'amharic': 'እኔ ወይኑ ነኝ፤ እናንተም ቅርንጫፎቹ ናችሁ፤ በእኔ ውስጥ የሚኖር እኔም በእርሱ ውስጥ ብዙ ፍሬ ያፈራል።',
        'english': 'John 15:5 - I am the vine, you are the branches. He who abides in Me, and I in him, bears much fruit.'
      },
      {
        'reference': 'መዝሙረ ዳዊት 34:8',
        'geez': 'ተሐሰሱ፡ ወርእዩ፡ እስመ፡ ሠናይ፡ እግዚአብሔር።',
        'amharic': 'ሞክሩና ተመልከቱ፤ እግዚአብሔር መልካም እንደ ሆነ።',
        'english': 'Psalm 34:8 - Oh, taste and see that the Lord is good!'
      },
      {
        'reference': '2 ቆሮንቶስ 5:17',
        'geez': 'ወእመቦ፡ ዘሀሎ፡ በክርስቶስ፡ ሐዲስ፡ ፍጥረት፡ ውእቱ።',
        'amharic': 'ማንም በክርስቶስ ውስጥ ከሆነ አዲስ ፍጡር ነው።',
        'english': '2 Corinthians 5:17 - Therefore, if anyone is in Christ, he is a new creation.'
      },
      {
        'reference': 'ምሳሌ 18:10',
        'geez': 'ስመ፡ እግዚአብሔር፡ ኀይል፡ ዐቢይ፡ ውእቱ።',
        'amharic': 'የእግዚአብሔር ስም ጠንካራ ግንብ ነው፤ ጻድቁ ወደ እርሱ ይሮጣል።',
        'english': 'Proverbs 18:10 - The name of the Lord is a strong tower; the righteous run to it and are safe.'
      },
      {
        'reference': 'ዮሐንስ 8:12',
        'geez': 'አነ፡ ውእቱ፡ ብርሃነ፡ ዓለም፡ ዘይከውን፡ ድኅሬየ፡ ኢየሐውር፡ በጽልመት።',
        'amharic': 'እኔ የዓለም ብርሃን ነኝ፤ የሚከተለኝ በጨለማ ውስጥ አይሄድም።',
        'english': 'John 8:12 - I am the light of the world. He who follows Me shall not walk in darkness.'
      },
      {
        'reference': 'መዝሙረ ዳዊት 119:105',
        'geez': 'ሠራግ፡ ለእገሪየ፡ ቃልከ፡ ወብርሃን፡ ለመንገድየ።',
        'amharic': 'ቃልህ ለእግሬ መብራት ለመንገዴም ብርሃን ነው።',
        'english': 'Psalm 119:105 - Your word is a lamp to my feet and a light to my path.'
      },
      {
        'reference': 'ኤፌሶን 2:8',
        'geez': 'በጸጋሁ፡ ድኅንክሙ፡ በሃይማኖት፡ ወዝንቱ፡ አኮ፡ እምኔክሙ፡ ሀበ፡ እግዚአብሔር።',
        'amharic': 'በጸጋ በእምነት ድነዋል፤ ይህም ከእናንተ አይደለም፤ የእግዚአብሔር ስጦታ ነው።',
        'english': 'Ephesians 2:8 - For by grace you have been saved through faith, and that not of yourselves; it is the gift of God.'
      },
      {
        'reference': 'ማቴዎስ 5:16',
        'geez': 'ከማዝ፡ ያብርህ፡ ብርሃንክሙ፡ ቅድመ፡ ሰብእ።',
        'amharic': 'ብርሃናችሁ በሰዎች ፊት ይብራ።',
        'english': 'Matthew 5:16 - Let your light so shine before men.'
      },
      {
        'reference': 'መዝሙረ ዳዊት 103:2-3',
        'geez': 'ባርኪ፡ ነፍስየ፡ ለእግዚአብሔር፡ ወኢትርስዒ፡ ኵሎ፡ ሠናያቲሁ።',
        'amharic': 'ነፍሴ ሆይ እግዚአብሔርን ባርኪ፤ ሁሉንም በጎነቱን አትርሺ።',
        'english': 'Psalm 103:2-3 - Bless the Lord, O my soul, and forget not all His benefits.'
      },
      {
        'reference': '1 ጴጥሮስ 5:7',
        'geez': 'ወኵሎ፡ ሐሳብክሙ፡ ውደይዎ፡ ላዕሌሁ፡ እስመ፡ ውእቱ፡ ይሜክረክሙ።',
        'amharic': 'ሁሉንም ጭንቀታችሁን በእርሱ ላይ ጣሉ፤ እርሱ ስለ እናንተ ይጨነቃል።',
        'english': '1 Peter 5:7 - Casting all your care upon Him, for He cares for you.'
      },
      {
        'reference': 'ሮሜ 12:2',
        'geez': 'ወኢትመስሉ፡ ለዝ፡ ዓለም፡ አላ፡ ተመየጡ፡ በምሕደሰ፡ ኅሊናክሙ።',
        'amharic': 'ለዚህ ዓለም አትመስሉ፤ ነገር ግን በአእምሮአችሁ መታደስ ተለወጡ።',
        'english': 'Romans 12:2 - And do not be conformed to this world, but be transformed by the renewing of your mind.'
      },
      {
        'reference': 'ኢሳይያስ 40:31',
        'geez': 'ወእለ፡ ይሴፎ፡ ለእግዚአብሔር፡ ይትመየጡ፡ ኀይለ።',
        'amharic': 'እግዚአብሔርን የሚጠብቁ ግን ኃይላቸውን ያድሳሉ።',
        'english': 'Isaiah 40:31 - But those who wait on the Lord shall renew their strength.'
      },
      {
        'reference': 'ዮሐንስ 16:33',
        'geez': 'በዓለም፡ ምንዳቤ፡ ይከውነክሙ፡ አላ፡ ተጸንዑ፡ እስመ፡ አነ፡ ዐረግኩ፡ ዓለመ።',
        'amharic': 'በዓለም ውስጥ ችግር ይኖራችኋል፤ ነገር ግን ተጽናኑ፤ እኔ ዓለምን አሸንፌአለሁ።',
        'english': 'John 16:33 - In the world you will have tribulation; but be of good cheer, I have overcome the world.'
      },
    ];
  }

  // Get verse for specific day (async version from DB)
  static Future<Map<String, String>> getVerseOfDayAsync() async {
    final versesFromDb = await DBHelper.getAllVerses();
    
    if (versesFromDb.isNotEmpty) {
        final dayOfYear = DateTime.now().difference(DateTime(DateTime.now().year, 1, 1)).inDays;
        final record = versesFromDb[dayOfYear % versesFromDb.length];
        return {
            'reference': record['reference'] ?? 'Unknown',
            'geez': record['geez'] ?? '',
            'amharic': record['amharic'] ?? '',
            'english': record['english'] ?? '',
        };
    }
    
    // Fallback to static list if DB is empty
    return getVerseOfDay();
  }

  // Get verse for specific day (cycles through the list)
  static Map<String, String> getVerseOfDay() {
    final verses = getDailyVerses();
    final dayOfYear = DateTime.now().difference(DateTime(DateTime.now().year, 1, 1)).inDays;
    return verses[dayOfYear % verses.length];
  }
}
