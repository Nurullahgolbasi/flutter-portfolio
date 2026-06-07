import 'package:flutter/material.dart';
import '../widgets/about_section.dart';

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF0F8FF),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        title: const Text('HAKKINDA',
            style: TextStyle(color: Color(0xFF0D47A1), fontWeight: FontWeight.bold, letterSpacing: 2)),
        centerTitle: true,
        leading: IconButton(
            icon: const Icon(Icons.arrow_back, color: Color(0xFF0D47A1)),
            onPressed: () => Navigator.pop(context)),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            Container(
              width: 100,
              height: 100,
              decoration: BoxDecoration(
                  color: const Color(0xFF29B6F6).withOpacity(0.15),
                  borderRadius: BorderRadius.circular(24)),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(24),
                child: Image.asset('assets/vera_logo.jpeg',
                    fit: BoxFit.contain,
                    errorBuilder: (_, __, ___) =>
                        const Icon(Icons.water_drop, size: 50, color: Color(0xFF29B6F6))),
              ),
            ),
            const SizedBox(height: 16),
            const Text('VERA',
                style: TextStyle(
                    fontSize: 28, fontWeight: FontWeight.w900, letterSpacing: 4, color: Color(0xFF0D47A1))),
            const Text('Versiyon 1.0.0', style: TextStyle(color: Colors.black54, fontSize: 13)),
            const SizedBox(height: 24),
            AboutSection(
                icon: Icons.water_drop,
                title: 'Misyonumuz',
                content: 'VERA, su kaynaklarının bilinçli kullanımını teşvik etmek ve toplumda su tasarrufu alışkanlığı oluşturmak amacıyla geliştirilmiş akıllı bir su takip uygulamasıdır.'),
            const SizedBox(height: 12),
            AboutSection(
                icon: Icons.eco,
                title: 'Neden VERA?',
                content: 'Dünya su kaynaklarının hızla tükendiği günümüzde, bireysel alışkanlıklarımız büyük fark yaratır. VERA ile evinizdeki su tüketimini izleyebilir, hedefler belirleyebilir ve tasarruf edebilirsiniz.'),
            const SizedBox(height: 12),
            AboutSection(
                icon: Icons.people,
                title: 'Ekibimiz',
                content: 'VERA, çevre mühendisleri ve yazılım geliştiricilerinden oluşan tutkulu bir ekip tarafından geliştirilmektedir.'),
            const SizedBox(height: 12),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                  color: const Color(0xFFE0F7FA),
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: const Color(0xFF80DEEA))),
              child: const Row(
                children: [
                  Text('🌊', style: TextStyle(fontSize: 28)),
                  SizedBox(width: 12),
                  Expanded(
                      child: Text('"SUYU KORU, GELECEĞİ KORU"',
                          style: TextStyle(
                              fontStyle: FontStyle.italic,
                              fontWeight: FontWeight.bold,
                              color: Color(0xFF0D47A1)))),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
