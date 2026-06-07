import 'package:flutter/material.dart';
import 'home_tab.dart';
import 'reminders_tab.dart';
import 'statistics_tab.dart';
import 'calendar_tab.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    final pages = [
      HomeTab(onRefresh: () => setState(() {})),
      const RemindersTab(),
      const StatisticsTab(),
      CalendarTab(),
    ];

    return Scaffold(
      body: pages[_selectedIndex],
      bottomNavigationBar: NavigationBar(
        selectedIndex: _selectedIndex,
        onDestinationSelected: (i) => setState(() => _selectedIndex = i),
        backgroundColor: Colors.white,
        indicatorColor: const Color(0xFF29B6F6).withOpacity(0.2),
        destinations: const [
          NavigationDestination(
              icon: Icon(Icons.home_outlined),
              selectedIcon: Icon(Icons.home, color: Color(0xFF0D47A1)),
              label: 'Ana Sayfa'),
          NavigationDestination(
              icon: Icon(Icons.alarm_outlined),
              selectedIcon: Icon(Icons.alarm, color: Color(0xFF0D47A1)),
              label: 'Hatırlatıcı'),
          NavigationDestination(
              icon: Icon(Icons.bar_chart_outlined),
              selectedIcon: Icon(Icons.bar_chart, color: Color(0xFF0D47A1)),
              label: 'İstatistik'),
          NavigationDestination(
              icon: Icon(Icons.calendar_month_outlined),
              selectedIcon: Icon(Icons.calendar_month, color: Color(0xFF0D47A1)),
              label: 'Takvim'),
        ],
      ),
    );
  }
}
