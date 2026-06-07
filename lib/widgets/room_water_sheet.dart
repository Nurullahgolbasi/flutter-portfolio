import 'package:flutter/material.dart';
import '../app_state.dart';

class RoomWaterSheet extends StatelessWidget {
  const RoomWaterSheet({super.key});

  static const Map<String, IconData> roomIcons = {
    'Banyo': Icons.bathtub,
    'Mutfak': Icons.kitchen,
    'Tuvalet': Icons.wc,
    'Bahçe': Icons.grass,
    'Çamaşır': Icons.local_laundry_service,
  };

  @override
  Widget build(BuildContext context) {
    final total = AppState.roomWater.values.fold(0, (a, b) => a + b);
    return Padding(
      padding: const EdgeInsets.all(20),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Oda Bazlı Su Tüketimi',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Color(0xFF0D47A1))),
          const SizedBox(height: 4),
          Text('Toplam: $total L/gün', style: const TextStyle(color: Colors.black54, fontSize: 13)),
          const SizedBox(height: 16),
          ...AppState.roomWater.entries.map((e) {
            final pct = (e.value / total * 100).toStringAsFixed(0);
            return Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: Row(
                children: [
                  Container(
                    width: 44,
                    height: 44,
                    decoration: BoxDecoration(
                      color: const Color(0xFF29B6F6).withOpacity(0.15),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Icon(roomIcons[e.key] ?? Icons.water, color: const Color(0xFF0D47A1)),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(e.key, style: const TextStyle(fontWeight: FontWeight.bold)),
                            Text('${e.value} L  ($pct%)',
                                style: const TextStyle(color: Colors.black54, fontSize: 12)),
                          ],
                        ),
                        const SizedBox(height: 4),
                        ClipRRect(
                          borderRadius: BorderRadius.circular(4),
                          child: LinearProgressIndicator(
                            value: e.value / total,
                            backgroundColor: Colors.grey.shade200,
                            color: const Color(0xFF29B6F6),
                            minHeight: 8,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            );
          }),
        ],
      ),
    );
  }
}
