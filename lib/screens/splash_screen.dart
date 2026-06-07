import 'package:flutter/material.dart';
import 'login_screen.dart';
import 'register_screen.dart';
import '../widgets/splash_button.dart';

class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFF0D47A1), Color(0xFF29B6F6), Color(0xFF80DEEA)],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: SafeArea(
          child: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  width: 160,
                  height: 160,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(32),
                    boxShadow: [
                      BoxShadow(color: Colors.black.withOpacity(0.15), blurRadius: 20, offset: const Offset(0, 8))
                    ],
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(32),
                    child: Image.asset(
                      'assets/vera_logo.jpeg',
                      fit: BoxFit.contain,
                      errorBuilder: (_, __, ___) =>
                          const Icon(Icons.water_drop, size: 80, color: Color(0xFF29B6F6)),
                    ),
                  ),
                ),
                const SizedBox(height: 32),
                const Text('VERA',
                    style: TextStyle(
                        color: Colors.white, fontSize: 36, fontWeight: FontWeight.w900, letterSpacing: 6)),
                const SizedBox(height: 6),
                const Text('SUYU KORU, GELECEĞİ KORU',
                    style: TextStyle(color: Colors.white70, fontSize: 11, letterSpacing: 2)),
                const SizedBox(height: 60),
                SplashButton(
                  label: 'KAYIT OL',
                  onTap: () => Navigator.push(
                      context, MaterialPageRoute(builder: (_) => const RegisterScreen())),
                ),
                const SizedBox(height: 16),
                SplashButton(
                  label: 'GİRİŞ YAP',
                  filled: false,
                  onTap: () => Navigator.push(
                      context, MaterialPageRoute(builder: (_) => const LoginScreen())),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
