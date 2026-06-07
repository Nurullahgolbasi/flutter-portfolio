import 'package:flutter/material.dart';
import '../app_state.dart';
import '../widgets/water_drop_painter.dart';
import '../widgets/falling_drops_painter.dart';
import '../widgets/water_add_button.dart';
import '../widgets/home_card.dart';
import '../widgets/room_water_sheet.dart';
import '../widgets/app_drawer.dart';
import 'profile_screen.dart';

class HomeTab extends StatefulWidget {
  final VoidCallback? onRefresh;
  const HomeTab({super.key, this.onRefresh});

  @override
  State<HomeTab> createState() => _HomeTabState();
}

class _HomeTabState extends State<HomeTab> with TickerProviderStateMixin {
  final int _goal = 2000;
  late AnimationController _waveCtrl;

  @override
  void initState() {
    super.initState();
    _waveCtrl = AnimationController(vsync: this, duration: const Duration(seconds: 2))..repeat();
  }

  @override
  void dispose() {
    _waveCtrl.dispose();
    super.dispose();
  }

  int get _current => AppState.todayWater();
  double get _progress => (_current / _goal).clamp(0.0, 1.0);

  void _addWater(int amount) {
    AppState.addWater(amount);
    setState(() {});
    widget.onRefresh?.call();
  }

  void _showRoomWater() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(24))),
      builder: (_) => const RoomWaterSheet(),
    );
  }

  void _showDrawer() {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(24))),
      builder: (_) => const AppDrawer(),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [Color(0xFF64B5F6), Color(0xFFB3E5FC), Color(0xFFE0F7FA)],
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
        ),
      ),
      child: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  GestureDetector(
                    onTap: _showDrawer,
                    child: const Icon(Icons.menu, color: Colors.white, size: 28),
                  ),
                  Row(
                    children: [
                      Text(AppState.userName ?? 'Kullanıcı',
                          style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                      const SizedBox(width: 8),
                      GestureDetector(
                        onTap: () => Navigator.push(context,
                                MaterialPageRoute(builder: (_) => const ProfileScreen()))
                            .then((_) => setState(() {})),
                        child: CircleAvatar(
                          backgroundColor: Colors.white30,
                          backgroundImage: AppState.profileImagePath != null
                              ? AssetImage(AppState.profileImagePath!) as ImageProvider
                              : null,
                          child: AppState.profileImagePath == null
                              ? const Icon(Icons.person, color: Colors.white)
                              : null,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 20),
              child: Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  'Merhaba!\nSu Takibini Sürdürün',
                  style: TextStyle(
                      color: Colors.white,
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      fontStyle: FontStyle.italic,
                      height: 1.4),
                ),
              ),
            ),
            const SizedBox(height: 20),
            GestureDetector(
              onTap: _showRoomWater,
              child: Stack(
                alignment: Alignment.center,
                children: [
                  AnimatedBuilder(
                    animation: _waveCtrl,
                    builder: (_, __) => SizedBox(
                      width: 220,
                      height: 220,
                      child: CustomPaint(painter: FallingDropsPainter(_waveCtrl.value)),
                    ),
                  ),
                  CustomPaint(
                    size: const Size(180, 200),
                    painter: WaterDropPainter(progress: _progress),
                  ),
                  Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text('$_current ml',
                          style: const TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold)),
                      Text('${_goal}ml hedef',
                          style: const TextStyle(color: Colors.white70, fontSize: 13)),
                      const SizedBox(height: 4),
                      Text('${(_progress * 100).toInt()}%',
                          style: const TextStyle(
                              color: Colors.white, fontSize: 28, fontWeight: FontWeight.w900)),
                      const SizedBox(height: 2),
                      const Text('Odaları gör →',
                          style: TextStyle(
                              color: Colors.white60,
                              fontSize: 11,
                              decoration: TextDecoration.underline)),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                WaterAddButton(label: '+100ml', onTap: () => _addWater(100)),
                const SizedBox(width: 12),
                WaterAddButton(label: '+250ml', onTap: () => _addWater(250)),
                const SizedBox(width: 12),
                WaterAddButton(label: '+500ml', onTap: () => _addWater(500)),
              ],
            ),
            const SizedBox(height: 16),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Container(
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.25),
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: Colors.white38),
                ),
                child: Row(
                  children: [
                    const Text('💧', style: TextStyle(fontSize: 22)),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Text(getTodayQuote(),
                          style: const TextStyle(
                              color: Colors.white, fontStyle: FontStyle.italic, fontSize: 12)),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 12),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Row(
                children: [
                  HomeCard(icon: Icons.alarm, label: 'Hatırlatıcı', color: const Color(0xFF29B6F6)),
                  const SizedBox(width: 10),
                  HomeCard(icon: Icons.bar_chart, label: 'İstatistikler', color: const Color(0xFF26C6DA)),
                  const SizedBox(width: 10),
                  HomeCard(icon: Icons.calendar_month, label: 'Takvim', color: const Color(0xFF4FC3F7)),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
