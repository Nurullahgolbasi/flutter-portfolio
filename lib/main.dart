import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:tabula/level_screen.dart';
import 'screens/level_screen.dart';

// Uygulamanın başlangıç noktası
void main() {
  WidgetsFlutterBinding.ensureInitialized();
  // Sadece dikey mod
  SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]);
  runApp(const TabooApp());
}

// Ana uygulama sınıfı
class TabooApp extends StatelessWidget {
  const TabooApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Tabula - Kelime Oyunu',
      theme: ThemeData(
        useMaterial3: true,
        brightness: Brightness.dark,
        colorScheme: ColorScheme.dark(
          primary: const Color(0xFFFF1493),
          surface: const Color(0xFF0A1628),
        ),
      ),
      home: const LevelScreen(),
    );
  }
}
