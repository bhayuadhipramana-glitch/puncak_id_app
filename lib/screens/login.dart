import 'package:flutter/material.dart';
import 'main_layout.dart';
import 'sign_up_screen.dart';

// StatelessWidget digunakan karena halaman login ini difokuskan pada penyusunan UI statis
// tanpa ada perubahan state lokal yang rumit (validasi form akan dipisah ke layer controller).
class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Scaffold adalah kerangka dasar untuk halaman Material Design.
    // Digunakan di sini untuk memberikan warna latar belakang utama (Dark Mode) dan menampung isi layar.
    return Scaffold(
      backgroundColor: const Color(0xFF0F172A),
      // SafeArea memastikan konten layar tidak tertutup oleh area sistem HP (seperti notch/poni atau status bar).
      body: SafeArea(
        // SingleChildScrollView memungkinkan konten di dalamnya bisa di-scroll secara vertikal.
        // Sangat penting digunakan pada form agar tidak terjadi error "Bottom Overflow" saat keyboard HP muncul.
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16.0),
          // Column menyusun widget anak-anaknya secara vertikal dari atas ke bawah.
          // Digunakan di sini untuk menyusun elemen header, form, tombol, dan footer.
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // SizedBox digunakan untuk memberikan jarak kosong vertikal (margin/spacing).
              const SizedBox(height: 80.0),

              // Text digunakan untuk menampilkan judul atau logo utama aplikasi.
              const Text(
                'PuncakID',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFFF8FAFC),
                ),
              ),

              const SizedBox(height: 8.0),

              // Text digunakan sebagai subtitle untuk memberi pesan sambutan.
              const Text(
                'Mulai petualanganmu',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 16, color: Color(0xFF94A3B8)),
              ),

              const SizedBox(height: 48.0),

              // TextFormField digunakan untuk menerima input teks (Email) dari pengguna.
              // Menggunakan style outline dan warna surface gelap sesuai panduan desain.
              TextFormField(
                style: const TextStyle(color: Color(0xFFF8FAFC)),
                decoration: InputDecoration(
                  filled: true,
                  fillColor: const Color(0xFF1E293B),
                  hintText: 'Email Address',
                  hintStyle: const TextStyle(color: Color(0xFF94A3B8)),
                  // Icon ditambahkan sebagai prefix (awalan) agar form terlihat lebih intuitif.
                  prefixIcon: const Icon(
                    Icons.email_outlined,
                    color: Color(0xFF94A3B8),
                  ),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8.0),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),

              const SizedBox(height: 16.0),

              // TextFormField digunakan kembali untuk input Password.
              // Properti 'obscureText: true' ditambahkan untuk menyembunyikan karakter teks yang diketik.
              TextFormField(
                obscureText: true,
                style: const TextStyle(color: Color(0xFFF8FAFC)),
                decoration: InputDecoration(
                  filled: true,
                  fillColor: const Color(0xFF1E293B),
                  hintText: 'Password',
                  hintStyle: const TextStyle(color: Color(0xFF94A3B8)),
                  prefixIcon: const Icon(
                    Icons.lock_outline,
                    color: Color(0xFF94A3B8),
                  ),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8.0),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),

              const SizedBox(height: 32.0),

              // ElevatedButton adalah tombol aksi utama yang menonjol untuk memicu proses Login.
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF10B981),
                  padding: const EdgeInsets.symmetric(vertical: 16.0),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8.0),
                  ),
                ),
                onPressed: () {
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const MainLayout(),
                    ),
                  );
                },
                // Text di dalam tombol sebagai label aksi.
                child: const Text(
                  'Login',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
              ),

              const SizedBox(height: 24.0),

              // Row menyusun widget anak-anaknya secara horizontal (kiri ke kanan).
              // Digunakan di sini untuk meletakkan teks footer bersebelahan dengan tombol Sign Up.
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text(
                    'Belum punya akun? ',
                    style: TextStyle(color: Color(0xFF94A3B8)),
                  ),

                  // GestureDetector digunakan agar teks "Sign Up" bisa mendeteksi interaksi klik/tap dari pengguna.
                  GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const SignUpScreen(),
                        ),
                      );
                    },
                    // Text yang diberi warna hijau agar tampak sebagai tombol interaktif.
                    child: const Text(
                      'Sign Up',
                      style: TextStyle(
                        color: Color(0xFF10B981),
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
