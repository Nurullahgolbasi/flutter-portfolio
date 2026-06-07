import 'package:flutter/material.dart';

class HowItWorksScreen extends StatelessWidget {
  const HowItWorksScreen({super.key});

  static const List<Map<String, dynamic>> steps = [
    {'icon': Icons.person_add, 'title': 'Kayıt Ol', 'desc': 'E-posta ve şifrenizle ücretsiz hesap oluşturun.'},
    {'icon': Icons.water_drop, 'title': 'Su Tüketimini Gir', 'desc': 'Ana ekrandan +100ml, +250ml veya +500ml butonlarıyla kaydedin.'},
    {'icon': Icons.home, 'title': 'Oda Bazlı Takip', 'desc': 'Su damlasına tıklayarak oda bazlı tüketimi görün.'},
    {'icon': Icons.alarm, 'title': 'Hatırlatıcı Kur', 'desc': 'Hatırlatıcı sekmesinden istediğiniz saate bildirim ekleyin.'},
    {'icon': Icons.bar_chart, 'title': 'İstatistikleri İzle', 'desc': 'Günlük, haftalık ve aylık istatistikleri grafiklerle takip edin.'},
    {'icon': Icons.calendar_month, 'title': 'Takvimde Görüntüle', 'desc': 'Geçmiş günlerdeki tüketimi takvim üzerinde görün.'},
    {'icon': Icons.emoji_nature, 'title': 'Tasarruf Yap', 'desc': 'Her gün değişen özlü sözlerle motivasyonunuzu canlı tutun.'},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF0F8FF),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        title: const Text('NASIL ÇALIŞIR?',
            style: TextStyle(color: Color(0xFF0D47A1), fontWeight: FontWeight.bold, letterSpacing: 1.5)),
        centerTitle: true,
        leading: IconButton(
            icon: const Icon(Icons.arrow_back, color: Color(0xFF0D47A1)),
            onPressed: () => Navigator.pop(context)),
      ),
      body: ListView.separated(
        padding: const EdgeInsets.all(16),
        itemCount: steps.length,
        separatorBuilder: (_, __) => const SizedBox(height: 10),
        itemBuilder: (context, i) {
          final step = steps[i];
          return Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                boxShadow: [const BoxShadow(color: Colors.black38, blurRadius: 6)]),
            child: Row(
              children: [
                Container(
                  width: 44,
                  height: 44,
                  decoration: BoxDecoration(
                      color: const Color(0xFF0D47A1), borderRadius: BorderRadius.circular(12)),
                  child: Center(
                      child: Text('${i + 1}',
                          style: const TextStyle(
                              color: Colors.white, fontWeight: FontWeight.bold, fontSize: 18))),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Icon(step['icon'] as IconData, color: const Color(0xFF29B6F6), size: 18),
                          const SizedBox(width: 6),
                          Text(step['title'] as String,
                              style: const TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 15,
                                  color: Color(0xFF0D47A1))),
                        ],
                      ),
                      const SizedBox(height: 4),
                      Text(step['desc'] as String,
                          style: const TextStyle(fontSize: 13, color: Colors.black87, height: 1.5)),
                    ],
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
