import 'dart:async';
import 'package:flutter/material.dart';
import 'package:tabula/taboo_card.dart';
import '../models/taboo_card.dart';

// Oyun ekranı - StatefulWidget
class GameScreen extends StatefulWidget {
  final List<TabooCard> cards;
  final CefrLevel level;

  const GameScreen({super.key, required this.cards, required this.level});

  @override
  State<GameScreen> createState() => _GameScreenState();
}

class _GameScreenState extends State<GameScreen>
    with SingleTickerProviderStateMixin {

  int index = 0;
  int score = 0;
  int passed = 0;
  bool showBack = false;
  late int timeLeft;
  Timer? timer;
  late AnimationController _animController;

  @override
  void initState() {
    super.initState();
    // Seviyeye göre başlangıç süresi
    timeLeft = widget.level == CefrLevel.A1A2
        ? 60
        : widget.level == CefrLevel.B1B2
            ? 45
            : 30;

    _animController = AnimationController(
      duration: const Duration(milliseconds: 300),
      vsync: this,
    );

    startTimer();
  }

  void startTimer() {
    timer = Timer.periodic(const Duration(seconds: 1), (t) {
      if (mounted) {
        setState(() {
          timeLeft--;
          if (timeLeft <= 0) {
            timer?.cancel();
            endGame();
          }
        });
      }
    });
  }

  @override
  void dispose() {
    timer?.cancel();
    _animController.dispose();
    super.dispose();
  }

  void toggleCard() {
    setState(() {
      showBack = !showBack;
      if (showBack) {
        _animController.forward();
      } else {
        _animController.reverse();
      }
    });
  }

  void endGame() {
    timer?.cancel();
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) {
        return AlertDialog(
          title: const Text("GAME OVER"),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text("TRUE: $score"),
              Text("RUST: $passed"),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context);
                Navigator.pop(context);
              },
              child: const Text("MAIN MENU"),
            ),
          ],
        );
      },
    );
  }

  void next(bool correct) {
    setState(() {
      if (correct) {
        score++;
      } else {
        passed++;
      }
      index++;
      if (index >= widget.cards.length) {
        endGame();
      }
      showBack = false;
      _animController.reset();
    });
  }

  @override
  Widget build(BuildContext context) {
    final card = widget.cards[index];

    return Scaffold(
      backgroundColor: const Color(0xFF0A1628),
      appBar: AppBar(
        title: const Text("Tabula"),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            // Sayaç
            Text(
              "Time: $timeLeft",
              style: const TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 20),
            // Skor satırı
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text("True: $score"),
                Text("Rust: $passed"),
              ],
            ),
            const SizedBox(height: 20),
            // Kart
            Expanded(
              child: GestureDetector(
                onTap: toggleCard,
                child: Card(
                  elevation: 10,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(20),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          showBack ? card.wordTr : card.word,
                          style: const TextStyle(
                            fontSize: 32,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 20),
                        const Divider(),
                        const SizedBox(height: 20),
                        Column(
                          children: (showBack
                                  ? card.forbiddenTr
                                  : card.forbidden)
                              .map(
                                (w) => Padding(
                                  padding: const EdgeInsets.symmetric(vertical: 4),
                                  child: Text(w, style: const TextStyle(fontSize: 18)),
                                ),
                              )
                              .toList(),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 20),
            // Aksiyon butonları
            Row(
              children: [
                Expanded(
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.orange,
                      padding: const EdgeInsets.all(20),
                    ),
                    onPressed: () => next(false),
                    child: const Text("RUST", style: TextStyle(fontSize: 20)),
                  ),
                ),
                const SizedBox(width: 20),
                Expanded(
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.green,
                      padding: const EdgeInsets.all(20),
                    ),
                    onPressed: () => next(true),
                    child: const Text("TRUE", style: TextStyle(fontSize: 20)),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
