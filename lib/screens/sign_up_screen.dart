import 'package:flutter/material.dart';

// StatelessWidget digunakan karena halaman pendaftaran (Register) ini berupa UI statis
// tanpa memerlukan pengelolaan state lokal yang rumit pada tahap awal.
class SignUpScreen extends StatelessWidget {
  const SignUpScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Scaffold adalah struktur tata letak dasar visual untuk Material Design.
    // Digunakan untuk memberikan warna latar belakang (Dark Mode) pada halaman.
    return Scaffold(
      backgroundColor: const Color(0xFF0F172A),
      // SafeArea berfungsi menghindari area intrusif pada layar HP (seperti notch atau status bar).
      body: SafeArea(
        // SingleChildScrollView memungkinkan layar untuk di-scroll vertikal,
        // mencegah error "Bottom Overflow" jika keyboard virtual HP menutupi form.
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16.0),
          // Column menyusun widget anak di dalamnya secara vertikal berurutan dari atas ke bawah.
          // CrossAxisAlignment.stretch digunakan agar semua anak di dalamnya memenuhi lebar layar.
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // SizedBox digunakan sebagai pemisah/jarak (margin) secara vertikal.
              const SizedBox(height: 64.0),

              // Text menampilkan teks "Create Account" sebagai judul utama halaman (Header).
              const Text(
                'Create Account',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFFF8FAFC),
                ),
              ),

              const SizedBox(height: 8.0),

              // Text menampilkan subtitle untuk melengkapi judul utama.
              const Text(
                'Start your journey with PuncakID',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 16, color: Color(0xFF94A3B8)),
              ),

              const SizedBox(height: 48.0),

              // TextFormField digunakan untuk menerima input teks (Full Name).
              // Warnanya disesuaikan dengan aturan Dark Mode menggunakan fillColor.
              TextFormField(
                style: const TextStyle(color: Color(0xFFF8FAFC)),
                decoration: InputDecoration(
                  filled: true,
                  fillColor: const Color(0xFF1E293B),
                  hintText: 'Full Name',
                  hintStyle: const TextStyle(color: Color(0xFF94A3B8)),
                  // Icon diletakkan sebagai awalan untuk merepresentasikan 'User' atau 'Person'.
                  prefixIcon: const Icon(
                    Icons.person_outline,
                    color: Color(0xFF94A3B8),
                  ),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8.0),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),

              const SizedBox(height: 16.0),

              // TextFormField digunakan kembali untuk menerima input teks (Climber Email).
              TextFormField(
                style: const TextStyle(color: Color(0xFFF8FAFC)),
                decoration: InputDecoration(
                  filled: true,
                  fillColor: const Color(0xFF1E293B),
                  hintText: 'Climber Email',
                  hintStyle: const TextStyle(color: Color(0xFF94A3B8)),
                  // Icon diletakkan sebagai awalan untuk merepresentasikan 'Email'.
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

              // TextFormField digunakan untuk input password (Security Key).
              // Properti 'obscureText: true' mengubah ketikan menjadi titik/bintang agar aman.
              TextFormField(
                obscureText: true,
                style: const TextStyle(color: Color(0xFFF8FAFC)),
                decoration: InputDecoration(
                  filled: true,
                  fillColor: const Color(0xFF1E293B),
                  hintText: 'Security Key',
                  hintStyle: const TextStyle(color: Color(0xFF94A3B8)),
                  // Icon diletakkan sebagai awalan untuk merepresentasikan keamanan atau 'Gembok'.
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

              // ElevatedButton adalah tombol aksi untuk memicu fungsi pengiriman data pendaftaran.
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF10B981),
                  padding: const EdgeInsets.symmetric(vertical: 16.0),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8.0),
                  ),
                ),
                onPressed: () {
                  // TODO: Implementasi navigasi kembali ke halaman Login
                },
                // Text di dalam tombol yang berperan sebagai label aksi "Sign Up".
                child: const Text(
                  'Sign Up',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
              ),

              const SizedBox(height: 24.0),

              // Row menyusun teks keterangan dan tombol navigasi secara horizontal bersebelahan.
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text(
                    'Already have an account? ',
                    style: TextStyle(color: Color(0xFF94A3B8)),
                  ),

                  // GestureDetector membuat widget apa pun, termasuk Text, dapat mendeteksi klik atau tap.
                  GestureDetector(
                    onTap: () {
                      // TODO: Implementasi navigasi kembali ke halaman Login
                      Navigator.pop(context);
                    },
                    // Text yang diberi styling seperti tombol teks agar pengguna tahu ini bisa diklik.
                    child: const Text(
                      'Login',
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
