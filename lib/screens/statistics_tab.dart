import 'package:flutter/material.dart';
import 'dart:math';
import '../app_state.dart';
import '../widgets/info_card.dart';
import '../widgets/stat_row.dart';

class StatisticsTab extends StatefulWidget {
  const StatisticsTab({super.key});

  @override
  State<StatisticsTab> createState() => _StatisticsTabState();
}

class _StatisticsTabState extends State<StatisticsTab> {
  int _tabIndex = 0;

  List<int> _getData() {
    final now = DateTime.now();
    if (_tabIndex == 0) {
      return List.generate(7, (i) {
        final d = now.subtract(Duration(days: 6 - i));
        final key =
            '${d.year}-${d.month.toString().padLeft(2, '0')}-${d.day.toString().padLeft(2, '0')}';
        return AppState.dailyWater[key] ?? (200 + (i * 80));
      });
    } else if (_tabIndex == 1) {
      return List.generate(4, (i) {
        int total = 0;
        for (int d = 0; d < 7; d++) {
          final day = now.subtract(Duration(days: (3 - i) * 7 + d));
          final key =
              '${day.year}-${day.month.toString().padLeft(2, '0')}-${day.day.toString().padLeft(2, '0')}';
          total += AppState.dailyWater[key] ?? (1400 + i * 200);
        }
        return total;
      });
    } else {
      return List.generate(6, (i) {
        final month = DateTime(now.year, now.month - (5 - i));
        int total = 0;
        for (final entry in AppState.dailyWater.entries) {
          final parts = entry.key.split('-');
          if (parts.length == 3) {
            final y = int.tryParse(parts[0]) ?? 0;
            final m = int.tryParse(parts[1]) ?? 0;
            if (y == month.year && m == month.month) total += entry.value;
          }
        }
        return total == 0 ? (20000 + i * 3000) : total;
      });
    }
  }

  List<String> _getLabels() {
    final now = DateTime.now();
    if (_tabIndex == 0) {
      const days = ['Pzt', 'Sal', 'Çar', 'Per', 'Cum', 'Cmt', 'Paz'];
      return List.generate(7, (i) {
        final d = now.subtract(Duration(days: 6 - i));
        return days[d.weekday - 1];
      });
    } else if (_tabIndex == 1) {
      return ['H1', 'H2', 'H3', 'H4'];
    } else {
      const months = ['', 'Oca', 'Şub', 'Mar', 'Nis', 'May', 'Haz', 'Tem', 'Ağu', 'Eyl', 'Eki', 'Kas', 'Ara'];
      return List.generate(6, (i) {
        final m = DateTime(now.year, now.month - (5 - i));
        return months[m.month];
      });
    }
  }

  String _unit() => _tabIndex == 0 ? 'ml' : (_tabIndex == 1 ? 'ml/hafta' : 'ml/ay');

  @override
  Widget build(BuildContext context) {
    final data = _getData();
    final labels = _getLabels();
    final maxVal = data.reduce(max).toDouble();
    final total = data.reduce((a, b) => a + b);
    final avg = total ~/ data.length;
    final maxD = data.reduce(max);
    final minD = data.reduce(min);

    return Scaffold(
      backgroundColor: const Color(0xFFF0F8FF),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        title: const Text('İSTATİSTİKLER',
            style: TextStyle(
                color: Color(0xFF0D47A1), fontWeight: FontWeight.bold, fontSize: 20, letterSpacing: 2)),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12)),
              child: Row(
                children: ['Günlük', 'Haftalık', 'Aylık'].asMap().entries.map((e) {
                  final selected = e.key == _tabIndex;
                  return Expanded(
                    child: GestureDetector(
                      onTap: () => setState(() => _tabIndex = e.key),
                      child: Container(
                        padding: const EdgeInsets.symmetric(vertical: 12),
                        decoration: BoxDecoration(
                          color: selected ? const Color(0xFF0D47A1) : Colors.transparent,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Center(
                          child: Text(e.value,
                              style: TextStyle(
                                  color: selected ? Colors.white : Colors.black54,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 14)),
                        ),
                      ),
                    ),
                  );
                }).toList(),
              ),
            ),
            const SizedBox(height: 16),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: [const BoxShadow(color: Colors.black38, blurRadius: 8)]),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Su Tüketimi (${_unit()})',
                      style: const TextStyle(fontWeight: FontWeight.bold, color: Color(0xFF0D47A1))),
                  const SizedBox(height: 16),
                  SizedBox(
                    height: 160,
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: List.generate(data.length, (i) {
                        final h = (data[i] / maxVal) * 130;
                        final isMax = data[i] == maxD;
                        return Column(
                          mainAxisAlignment: MainAxisAlignment.end,
                          children: [
                            Container(
                              width: 28,
                              height: h,
                              decoration: BoxDecoration(
                                color: isMax ? const Color(0xFF0D47A1) : const Color(0xFF29B6F6),
                                borderRadius: BorderRadius.circular(6),
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text('${data[i]}',
                                style: const TextStyle(fontSize: 9, color: Colors.black54)),
                          ],
                        );
                      }),
                    ),
                  ),
                  const SizedBox(height: 8),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: labels
                        .map((d) => Text(d, style: const TextStyle(fontSize: 11, color: Colors.black54)))
                        .toList(),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: [const BoxShadow(color: Colors.black38, blurRadius: 8)]),
              child: Column(
                children: [
                  StatRow('Toplam', '$total ${_unit()}'),
                  StatRow('Ortalama', '$avg ${_unit()}'),
                  StatRow('En Yüksek', '$maxD ${_unit()}'),
                  StatRow('En Düşük', '$minD ${_unit()}'),
                ],
              ),
            ),
            const SizedBox(height: 16),
            const InfoCard(icon: '⚠️', text: 'Günlük 700 L üzeri su tüketimi yüksek kabul edilir.', italic: true),
            const SizedBox(height: 8),
            const InfoCard(icon: '✅', text: '300–500 L arası ideal tüketimdir.', italic: true),
            const SizedBox(height: 16),
            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                  color: const Color(0xFFE0F7FA),
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: const Color(0xFF80DEEA))),
              child: Row(
                children: [
                  const Text('💡', style: TextStyle(fontSize: 24)),
                  const SizedBox(width: 10),
                  Expanded(
                      child: Text(getTodayQuote(),
                          style: const TextStyle(
                              fontStyle: FontStyle.italic, color: Color(0xFF0D47A1), fontSize: 12))),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
