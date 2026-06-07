import 'package:flutter/material.dart';
import '../app_state.dart';
import '../widgets/profile_field.dart';
import '../widgets/stat_row.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  late TextEditingController _nameCtrl;
  late TextEditingController _emailCtrl;

  @override
  void initState() {
    super.initState();
    _nameCtrl = TextEditingController(text: AppState.userName ?? '');
    _emailCtrl = TextEditingController(text: AppState.userEmail ?? '');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF0F8FF),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        title: const Text('PROFİL',
            style: TextStyle(color: Color(0xFF0D47A1), fontWeight: FontWeight.bold, letterSpacing: 2)),
        centerTitle: true,
        leading: IconButton(
            icon: const Icon(Icons.arrow_back, color: Color(0xFF0D47A1)),
            onPressed: () => Navigator.pop(context)),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            const SizedBox(height: 10),
            Stack(
              children: [
                CircleAvatar(
                  radius: 60,
                  backgroundColor: const Color(0xFF29B6F6).withOpacity(0.2),
                  backgroundImage: AppState.profileImagePath != null
                      ? AssetImage(AppState.profileImagePath!) as ImageProvider
                      : null,
                  child: AppState.profileImagePath == null
                      ? const Icon(Icons.person, size: 60, color: Color(0xFF29B6F6))
                      : null,
                ),
                Positioned(
                  bottom: 0,
                  right: 0,
                  child: GestureDetector(
                    onTap: () => ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                            content: Text('Fotoğraf seçme için image_picker paketi ekleyin'))),
                    child: Container(
                      padding: const EdgeInsets.all(8),
                      decoration: const BoxDecoration(
                          color: Color(0xFF0D47A1), shape: BoxShape.circle),
                      child: const Icon(Icons.camera_alt, color: Colors.white, size: 18),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 24),
            ProfileField(label: 'Ad Soyad', controller: _nameCtrl, icon: Icons.person),
            const SizedBox(height: 16),
            ProfileField(label: 'E-posta', controller: _emailCtrl, icon: Icons.email),
            const SizedBox(height: 32),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  AppState.userName = _nameCtrl.text;
                  AppState.userEmail = _emailCtrl.text;
                  ScaffoldMessenger.of(context)
                      .showSnackBar(const SnackBar(content: Text('Profil güncellendi!')));
                  Navigator.pop(context);
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF0D47A1),
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                ),
                child: const Text('KAYDET',
                    style: TextStyle(fontWeight: FontWeight.bold, letterSpacing: 1.5)),
              ),
            ),
            const SizedBox(height: 20),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: [const BoxShadow(color: Colors.black38, blurRadius: 8)]),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('Özet',
                      style: TextStyle(
                          fontWeight: FontWeight.bold, color: Color(0xFF0D47A1), fontSize: 16)),
                  const SizedBox(height: 12),
                  StatRow('Bugün', '${AppState.todayWater()} ml'),
                  StatRow('Toplam kayıtlı gün', '${AppState.dailyWater.length}'),
                  StatRow('Aktif hatırlatıcı', '${AppState.reminders.length}'),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
