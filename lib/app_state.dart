class AppState {
  static String? userName;
  static String? userEmail;
  static String? profileImagePath;

  static Map<String, int> dailyWater = {};

  static Map<String, int> roomWater = {
    'Banyo': 45,
    'Mutfak': 30,
    'Tuvalet': 20,
    'Bahçe': 15,
    'Çamaşır': 10,
  };

  static List<Map<String, String>> reminders = [
    {'time': '08:00', 'message': 'Sabah 2 bardak su iç!'},
    {'time': '12:00', 'message': 'Öğle su kontrolü'},
    {'time': '20:00', 'message': 'Akşam su tüketimini gözden geçir'},
  ];

  static String todayKey() {
    final now = DateTime.now();
    return '${now.year}-${now.month.toString().padLeft(2, '0')}-${now.day.toString().padLeft(2, '0')}';
  }

  static int todayWater() => dailyWater[todayKey()] ?? 0;

  static void addWater(int ml) {
    final key = todayKey();
    dailyWater[key] = (dailyWater[key] ?? 0) + ml;
  }
}

const List<String> waterQuotes = [
  '"Su hayattır, tasarruf ise geleceğin temelidir."',
  '"Bir damla suyu israf etmek, bir nesli susuz bırakmaktır."',
  '"Suyu koru, çünkü onsuz hiçbir şey büyüyemez."',
  '"Musluktan akan her damla, doğadan alınan bir borçtur."',
  '"Bugün tasarruf ettiğin su, yarının umududur."',
  '"Temiz su, dünyanın en değerli hazinesidir."',
  '"Su israfı yapmak, geleceği çalmaktır."',
  '"Her damlayı say, çünkü her damla önemlidir."',
  '"Su kıtlığı kapıdayken lüks gibi kullanma."',
  '"Doğa sana su verir; sen de ona saygı göster."',
  '"Bir bardak su bile bir yaşam kurtarabilir."',
  '"Suyu değerli bil, yoksa değerini yokluğunda öğrenirsin."',
  '"Nehirler kurumadan önce düşünelim."',
  '"Su tasarrufu en basit ama en etkili çevre eylemidir."',
  '"Yarının nesilleri için bugün bir damla bile önemli."',
  '"Suyun değerini susuz kalanlardan sor."',
  '"Küçük alışkanlıklar, büyük değişimler yaratır."',
  '"Her gün az bir su tasarrufu, yılda büyük bir fark demektir."',
  '"Su; en saf, en değerli ve en kırılgan kaynaktır."',
  '"Suyu korumak, yarını korumaktır."',
  '"Doğanın bize sunduğu en büyük armağan sudur."',
  '"Gelecek nesiller için su bırak."',
  '"Israfın en tehlikelisi, su israfıdır."',
  '"Suyun tadını ancak onu kaybedince anlarsın."',
  '"Çocuklarına dünyayı değil, suyu miras bırak."',
  '"Her damla su, bir umut filizinin tohumdur."',
  '"Muslukları kapatmak, geleceği açmaktır."',
  '"Su kıtlığı insanlığın en büyük tehdididir."',
  '"Suyu sevenler, hayatı sever."',
  '"Bir damla bile israf etme; denizler damlalardan oluşur."',
  '"Suyu korumak bir görev değil, bir sorumluluktur."',
];

String getTodayQuote() {
  final dayOfYear = DateTime.now().difference(DateTime(DateTime.now().year, 1, 1)).inDays;
  return waterQuotes[dayOfYear % waterQuotes.length];
}
