import 'package:flutter/material.dart';
import 'package:tabula/cards_data.dart';
import 'package:tabula/taboo_card.dart';
import '../models/taboo_card.dart';
import '../data/cards_data.dart';
import 'game_screen.dart';

// Seviye seçim ekranı widget'ı
class LevelScreen extends StatelessWidget {
  const LevelScreen({super.key});

  get fontWeig => null;

  // Oyunu başlatan metod
  void start(BuildContext context, CefrLevel level) {
    // Seçilen seviyeye göre kartları filtrele ve karıştır
    final cards = allCards.where((c) => c?.level == level).toList()..shuffle();

    // Seviyeye göre maksimum kart sayısı belirle
    final maxCards = level == CefrLevel.A1A2
        ? 20  // Başlangıç: 20 kart
        : level == CefrLevel.B1B2
            ? 15  // Orta: 15 kart
            : 12; // İleri: 12 kart

    // Kart listesini sınırla
    final limitedCards = cards.take(maxCards).toList();

    // Oyun ekranına geçiş yap
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => GameScreen(cards: limitedCards, level: level),
      ),
    );
  }

  // Seviye butonu oluşturan yardımcı metod
  Widget levelButton(BuildContext context, String title, String subtitle,
      Color color, IconData icon, CefrLevel level) {
    return Card(
      elevation: 8,
      margin: const EdgeInsets.symmetric(vertical: 10),
      child: InkWell(
        onTap: () => start(context, level),
        borderRadius: BorderRadius.circular(16),
        child: Container(
          padding: const EdgeInsets.all(24),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            gradient: LinearGradient(
              // ignore: deprecated_member_use
              colors: [color.withOpacity(0.8), color],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
          child: Row(
            children: [
              Icon(icon, size: 40, color: Colors.white),
              const SizedBox(width: 20),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: const TextStyle(fontSize: 24),
                    ),
                    Text(
                      subtitle,
                      style: TextStyle(
                        fontSize: 14,
                        // ignore: deprecated_member_use
                        color: Colors.white.withOpacity(0.9),
                      ),
                    ),
                  ],
                ),
              ),
              const Icon(Icons.arrow_forward_ios, color: Colors.white),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0A1628),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const SizedBox(height: 40),
              // Logo ve başlık
              Container(
                decoration: BoxDecoration(
                  color: const Color(0xFF6B2C91),
                  borderRadius: BorderRadius.circular(20),
                ),
                padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
                child: const Text(
                  "Tabula",
                  style: TextStyle(
                    fontSize: 48,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
              ),
              const SizedBox(height: 16),
              const Text(
                " WORD GAME",
                style: TextStyle(
                  fontSize: 20,
                  color: Colors.white70,
                  letterSpacing: 4,
                ),
              ),
              const SizedBox(height: 8),
              const Text(
                "Explain it without using forbidden words!",
                style: TextStyle(fontSize: 14, color: Colors.white54),
              ),
              const SizedBox(height: 60),
              const Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  "Select Level:",
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.w600,
                    color: Colors.white,
                  ),
                ),
              ),
              const SizedBox(height: 20),
              // Başlangıç seviyesi butonu (yeşil)
              levelButton(context, "Beginning", "60 seconds • 20 cards",
                  Colors.green, Icons.school, CefrLevel.A1A2),
              // Orta seviye butonu (sarı/turuncu)
              levelButton(context, "Middle", "45 second • 15 cards",
                  Colors.orange, Icons.trending_up, CefrLevel.B1B2),
              // İleri seviye butonu (kırmızı)
              levelButton(context, "Forward", "30 second • 12 cards",
                  Colors.red, Icons.emoji_events, CefrLevel.C1C2),
              const Spacer(),
              const Text(
                "Play and have fun with your team!",
                style: TextStyle(color: Colors.white38),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

extension on Object? {
  get level => null;
}
