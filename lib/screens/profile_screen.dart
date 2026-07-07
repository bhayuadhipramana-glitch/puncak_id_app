import 'package:flutter/material.dart';
import '../main.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0F172A),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const SizedBox(height: 32),
              // CircleAvatar digunakan untuk menampilkan foto profil pengguna dalam bentuk lingkaran.
              // Sangat cocok untuk UI profil karena memberikan tampilan yang memusat dan estetik.
              const CircleAvatar(
                radius: 50,
                backgroundColor: Color(0xFF1E293B),
                child: Icon(Icons.person, size: 50, color: Color(0xFF94A3B8)),
              ),
              const SizedBox(height: 16),
              const Text(
                "Martha Sang Raja Iblis Pendaki",
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFFF8FAFC),
                  fontFamily: 'Plus Jakarta Sans',
                ),
              ),
              const SizedBox(height: 4),
              const Text(
                "rian@puncak.id",
                style: TextStyle(
                  fontSize: 14,
                  color: Color(0xFF94A3B8),
                  fontFamily: 'Plus Jakarta Sans',
                ),
              ),
              const SizedBox(height: 40),
              Card(
                color: const Color(0xFF1E293B),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                margin: EdgeInsets.zero,
                child: Column(
                  children: [
                    // ListTile sangat ideal untuk membuat baris menu pengaturan karena sudah menyediakan
                    // slot bawaan untuk ikon di kiri (leading), teks di tengah (title/subtitle),
                    // dan widget aksi di kanan (trailing) dengan padding dan alignment yang presisi.
                    ListTile(
                      leading: const Icon(
                        Icons.dark_mode,
                        color: Color(0xFFF8FAFC),
                      ),
                      title: const Text(
                        "Dark Mode",
                        style: TextStyle(color: Color(0xFFF8FAFC)),
                      ),
                      trailing: ValueListenableBuilder<ThemeMode>(
                        valueListenable: themeNotifier,
                        builder: (_, ThemeMode currentMode, __) {
                          return Switch(
                            value: currentMode == ThemeMode.dark,
                            onChanged: (bool value) {
                              themeNotifier.value = value
                                  ? ThemeMode.dark
                                  : ThemeMode.light;
                            },
                            activeColor: const Color(0xFF10B981),
                          );
                        },
                      ),
                    ),
                    const Divider(color: Color(0xFF0F172A), height: 1),
                    // ListTile sangat ideal untuk membuat baris menu pengaturan karena menyederhanakan
                    // pembuatan layout baris yang kompleks menjadi sangat ringkas.
                    ListTile(
                      leading: const Icon(
                        Icons.language,
                        color: Color(0xFFF8FAFC),
                      ),
                      title: const Text(
                        "Language",
                        style: TextStyle(color: Color(0xFFF8FAFC)),
                      ),
                      trailing: const Icon(
                        Icons.chevron_right,
                        color: Color(0xFF94A3B8),
                      ),
                    ),
                  ],
                ),
              ),
              const Spacer(),
              SizedBox(
                width: double.infinity,
                child: OutlinedButton(
                  onPressed: () {
                    // TODO: Logika hapus token/sesi
                  },
                  style: OutlinedButton.styleFrom(
                    side: const BorderSide(color: Colors.red),
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: const Text(
                    "Logout",
                    style: TextStyle(
                      color: Colors.red,
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
