import 'package:flutter/material.dart';
import '../app_state.dart';
import '../widgets/legend_dot.dart';
import '../widgets/program_section.dart';

class CalendarTab extends StatefulWidget {
  const CalendarTab({super.key});

  @override
  State<CalendarTab> createState() => _CalendarTabState();
}

class _CalendarTabState extends State<CalendarTab> {
  DateTime _focusedMonth = DateTime(DateTime.now().year, DateTime.now().month);
  int? _selectedDay;

  static const List<String> _weekDays = ['M', 'T', 'W', 'T', 'F', 'S', 'S'];
  static const List<String> _dailyProgram = [
    '🚿 Duş süresini kısalt (5 dk yeterli)',
    '🚰 Akan musluğu hemen kapat',
    '🥤 8 bardak su hedefine ulaş',
  ];
  static const List<String> _weeklyProgram = [
    '🌍 Haftanın hedefi: suyu bilinçli kullan',
    '💧 Haftalık su tüketimini gözden geçir',
    '🪴 Bitkileri sabah sula, buharlaşma azalır',
  ];

  void _prevMonth() =>
      setState(() => _focusedMonth = DateTime(_focusedMonth.year, _focusedMonth.month - 1));
  void _nextMonth() =>
      setState(() => _focusedMonth = DateTime(_focusedMonth.year, _focusedMonth.month + 1));

  String _monthName(int m) {
    const names = ['', 'Ocak', 'Şubat', 'Mart', 'Nisan', 'Mayıs', 'Haziran', 'Temmuz', 'Ağustos', 'Eylül', 'Ekim', 'Kasım', 'Aralık'];
    return names[m];
  }

  int _getWaterForDay(int day) {
    final key =
        '${_focusedMonth.year}-${_focusedMonth.month.toString().padLeft(2, '0')}-${day.toString().padLeft(2, '0')}';
    return AppState.dailyWater[key] ?? 0;
  }

  Color _dayColor(int water) {
    if (water == 0) return Colors.transparent;
    if (water >= 2000) return const Color(0xFF0D47A1);
    if (water >= 1000) return const Color(0xFF29B6F6);
    return const Color(0xFF80DEEA);
  }

  @override
  Widget build(BuildContext context) {
    final firstDay = DateTime(_focusedMonth.year, _focusedMonth.month, 1);
    final daysInMonth = DateTime(_focusedMonth.year, _focusedMonth.month + 1, 0).day;
    final offset = firstDay.weekday - 1;
    final now = DateTime.now();

    return Scaffold(
      backgroundColor: const Color(0xFFF0F8FF),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        title: const Text('TAKVİM',
            style: TextStyle(
                color: Color(0xFF0D47A1), fontWeight: FontWeight.bold, fontSize: 20, letterSpacing: 2)),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                LegendDot(color: const Color(0xFF80DEEA), label: '< 1000ml'),
                const SizedBox(width: 12),
                LegendDot(color: const Color(0xFF29B6F6), label: '1000–2000ml'),
                const SizedBox(width: 12),
                LegendDot(color: const Color(0xFF0D47A1), label: '≥ 2000ml'),
              ],
            ),
            const SizedBox(height: 12),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: [const BoxShadow(color: Colors.black38, blurRadius: 8)]),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text('${_monthName(_focusedMonth.month)} ${_focusedMonth.year}',
                          style: const TextStyle(
                              fontWeight: FontWeight.bold, fontSize: 16, color: Color(0xFF0D47A1))),
                      Row(
                        children: [
                          IconButton(
                              onPressed: _prevMonth,
                              icon: const Icon(Icons.chevron_left, color: Color(0xFF0D47A1))),
                          IconButton(
                              onPressed: _nextMonth,
                              icon: const Icon(Icons.chevron_right, color: Color(0xFF0D47A1))),
                        ],
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: _weekDays
                        .map((d) => Expanded(
                            child: Center(
                                child: Text(d,
                                    style: const TextStyle(
                                        fontWeight: FontWeight.bold,
                                        color: Colors.black54,
                                        fontSize: 13)))))
                        .toList(),
                  ),
                  const SizedBox(height: 6),
                  GridView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 7, childAspectRatio: 0.9),
                    itemCount: offset + daysInMonth,
                    itemBuilder: (context, index) {
                      if (index < offset) return const SizedBox();
                      final day = index - offset + 1;
                      final isToday = day == now.day &&
                          _focusedMonth.month == now.month &&
                          _focusedMonth.year == now.year;
                      final isSelected = day == _selectedDay;
                      final water = _getWaterForDay(day);
                      final dc = _dayColor(water);

                      return GestureDetector(
                        onTap: () => setState(() => _selectedDay = day),
                        child: Container(
                          margin: const EdgeInsets.all(2),
                          decoration: BoxDecoration(
                            color: isToday
                                ? const Color(0xFF0D47A1)
                                : isSelected
                                    ? const Color(0xFF29B6F6).withOpacity(0.3)
                                    : dc,
                            shape: BoxShape.circle,
                            border: isSelected
                                ? Border.all(color: const Color(0xFF29B6F6), width: 2)
                                : null,
                          ),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text('$day',
                                  style: TextStyle(
                                      color: isToday
                                          ? Colors.white
                                          : (dc != Colors.transparent ? Colors.white : Colors.black87),
                                      fontWeight: isToday ? FontWeight.bold : FontWeight.normal,
                                      fontSize: 12)),
                              if (water > 0 && !isToday)
                                Text('${(water / 1000).toStringAsFixed(1)}L',
                                    style: const TextStyle(fontSize: 7, color: Colors.white70)),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                ],
              ),
            ),
            if (_selectedDay != null) ...[
              const SizedBox(height: 16),
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                    color: const Color(0xFFE3F2FD),
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(color: const Color(0xFF90CAF9))),
                child: Row(
                  children: [
                    const Icon(Icons.water_drop, color: Color(0xFF0D47A1), size: 28),
                    const SizedBox(width: 12),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('$_selectedDay ${_monthName(_focusedMonth.month)}',
                            style: const TextStyle(fontWeight: FontWeight.bold, color: Color(0xFF0D47A1))),
                        Text('${_getWaterForDay(_selectedDay!)} ml tüketildi',
                            style: const TextStyle(fontSize: 14, color: Colors.black87)),
                      ],
                    ),
                  ],
                ),
              ),
            ],
            const SizedBox(height: 20),
            ProgramSection(title: 'GÜNLÜK PROGRAM', items: _dailyProgram),
            const SizedBox(height: 16),
            ProgramSection(title: 'HAFTALIK PROGRAM', items: _weeklyProgram),
            const SizedBox(height: 20),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                  color: const Color(0xFFE0F7FA),
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: const Color(0xFF80DEEA))),
              child: Row(
                children: [
                  Expanded(
                      child: Text(getTodayQuote(),
                          style: const TextStyle(
                              fontStyle: FontStyle.italic, color: Color(0xFF0D47A1), fontSize: 13))),
                  const SizedBox(width: 12),
                  const Text('🏆', style: TextStyle(fontSize: 36)),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
