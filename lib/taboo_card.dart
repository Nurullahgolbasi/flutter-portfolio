// CEFR dil seviyelerini temsil eden enum (sıralı sabit değerler listesi)
enum CefrLevel {
  // Başlangıç seviyesi (A1-A2)
  // ignore: constant_identifier_names
  A1A2,
  // Orta seviye (B1-B2)
  // ignore: constant_identifier_names
  B1B2,
  // İleri seviye (C1-C2)
  // ignore: constant_identifier_names
  C1C2
}

// Tabu kartı veri modeli sınıfı - her kelime için bilgileri tutar
class TabooCard {
  // Ana kelime (İngilizce)
  final String word;
  // Kelimenin Türkçe karşılığı
  final String wordTr;
  // Yasaklı İngilizce kelimeler listesi
  final List<String> forbidden;
  // Yasaklı Türkçe kelimeler listesi
  final List<String> forbiddenTr;
  // Kelimenin zorluk seviyesi
  final CefrLevel level;

  // Constructor - yapıcı metod, zorunlu tüm alanları alır
  TabooCard({
    required this.word,
    required this.wordTr,
    required this.forbidden,
    required this.forbiddenTr,
    required this.level,
  });
}
