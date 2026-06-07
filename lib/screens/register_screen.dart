import 'package:flutter/material.dart';
import '../app_state.dart';
import 'main_screen.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final _nameCtrl = TextEditingController();
  final _emailCtrl = TextEditingController();
  final _passCtrl = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFF0D47A1), Color(0xFF29B6F6)],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 28),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                IconButton(
                    icon: const Icon(Icons.arrow_back, color: Colors.white),
                    onPressed: () => Navigator.pop(context)),
                const SizedBox(height: 20),
                const Text('Kayıt Ol',
                    style: TextStyle(color: Colors.white, fontSize: 32, fontWeight: FontWeight.bold)),
                const SizedBox(height: 30),
                _buildField('Ad Soyad', Icons.person, _nameCtrl),
                const SizedBox(height: 16),
                _buildField('E-posta', Icons.email, _emailCtrl),
                const SizedBox(height: 16),
                _buildField('Şifre', Icons.lock, _passCtrl, obscure: true),
                const SizedBox(height: 32),
                GestureDetector(
                  onTap: () {
                    if (_nameCtrl.text.trim().isEmpty) {
                      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
                          content: Text('Lütfen adınızı girin'),
                          backgroundColor: Colors.redAccent));
                      return;
                    }
                    if (_emailCtrl.text.trim().isEmpty || !_emailCtrl.text.contains('@')) {
                      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
                          content: Text('Geçerli bir e-posta girin'),
                          backgroundColor: Colors.redAccent));
                      return;
                    }
                    if (_passCtrl.text.length < 6) {
                      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
                          content: Text('Şifre en az 6 karakter olmalı'),
                          backgroundColor: Colors.redAccent));
                      return;
                    }
                    AppState.userName = _nameCtrl.text.trim();
                    AppState.userEmail = _emailCtrl.text.trim();
                    Navigator.pushReplacement(
                        context, MaterialPageRoute(builder: (_) => const MainScreen()));
                  },
                  child: Container(
                    width: double.infinity,
                    height: 54,
                    decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(30)),
                    child: const Center(
                      child: Text('KAYIT OL',
                          style: TextStyle(
                              color: Color(0xFF0D47A1),
                              fontWeight: FontWeight.bold,
                              fontSize: 16,
                              letterSpacing: 1.5)),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildField(String hint, IconData icon, TextEditingController ctrl, {bool obscure = false}) {
    return TextField(
      controller: ctrl,
      obscureText: obscure,
      style: const TextStyle(color: Colors.white),
      decoration: InputDecoration(
        hintText: hint,
        hintStyle: const TextStyle(color: Colors.white60),
        prefixIcon: Icon(icon, color: Colors.white70),
        enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(16),
            borderSide: const BorderSide(color: Colors.white38)),
        focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(16),
            borderSide: const BorderSide(color: Colors.white)),
        filled: true,
        fillColor: Colors.white.withOpacity(0.1),
      ),
    );
  }
}
