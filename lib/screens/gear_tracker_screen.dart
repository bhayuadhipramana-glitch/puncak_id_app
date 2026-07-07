import 'package:flutter/material.dart';

// StatelessWidget digunakan karena halaman Gear Tracker ini hanya sebagai representasi UI (slicing) statis.
// Nantinya, state management (seperti Provider/Bloc) akan dipasang di luar class UI ini.
class GearTrackerScreen extends StatelessWidget {
  const GearTrackerScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    // Scaffold bertindak sebagai kerangka layar yang mengatur tema latar belakang utama (Dark Mode).
    return Scaffold(
      backgroundColor: const Color(0xFF0F172A),
      // SafeArea membatasi area render UI agar tidak menabrak batas fisik/sistem HP seperti notch.
      body: SafeArea(
        // Column menyusun layout dari atas ke bawah: Header statis di atas, List bisa di-scroll di bawah.
        child: Column(
          children: [
            // Padding digunakan untuk membuat Custom Header agar tulisan tidak terlalu mepet dengan ujung layar.
            Padding(
              padding: const EdgeInsets.all(16.0),
              // Row menyusun elemen di dalam header secara horizontal (berjajar ke samping).
              child: Row(
                children: const [
                  Text(
                    'Gear Tabungan',
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFFF8FAFC),
                    ),
                  ),
                ],
              ),
            ),

            // Expanded memberi instruksi kepada ListView untuk "rakus" mengambil seluruh sisa layar yang tersedia di bawah Header.
            Expanded(
              // ListView merender daftar secara statis. Cocok digunakan jika elemen UI sudah fix (seperti 2 card hardcode ini),
              // tidak seperti ListView.builder yang digunakan untuk me-render ratusan data dinamis dari API.
              child: ListView(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16.0,
                  vertical: 8.0,
                ),
                children: [
                  // ==================== CARD 1 (STATE: SAVING) ====================
                  // Card digunakan untuk mengotakkan satu item gear dengan efek border melengkung (radius 12).
                  Card(
                    color: const Color(0xFF1E293B),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12.0),
                    ),
                    // Padding dalam card memberikan batas (margin internal) antara teks dan dinding Card.
                    child: Padding(
                      padding: const EdgeInsets.all(16.0),
                      // Column menyusun isi Card: Judul -> Progress Bar -> Status Teks.
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'Sepatu Trekking',
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              color: Color(0xFFF8FAFC),
                            ),
                          ),
                          const SizedBox(height: 12.0),

                          // PENTING: LinearProgressIndicator biasanya menerima variabel dinamis dari State Logic (backend).
                          // Nilainya direpresentasikan dengan tipe data `double` mulai dari 0.0 (0%) hingga 1.0 (100%).
                          // Dalam kondisi nyata, Anda tidak akan menulis angka `0.6`, melainkan `value: currentSavings / targetPrice`.
                          // Namun di sini kita menaruh "hardcode" nilai (0.6) murni untuk demonstrasi UI.
                          const LinearProgressIndicator(
                            value: 0.6, // Representasi 60%
                            backgroundColor: Color(0xFF334155),
                            valueColor: AlwaysStoppedAnimation<Color>(
                              Color(0xFF10B981),
                            ),
                          ),

                          const SizedBox(height: 8.0),

                          const Text(
                            'Saving...',
                            style: TextStyle(
                              fontSize: 12,
                              color: Color(0xFF94A3B8),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),

                  const SizedBox(height: 16.0),

                  // ==================== CARD 2 (STATE: COMPLETED) ====================
                  Card(
                    color: const Color(0xFF1E293B),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12.0),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(16.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'Tenda Dome',
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              color: Color(0xFFF8FAFC),
                            ),
                          ),
                          const SizedBox(height: 12.0),

                          // PENTING: LinearProgressIndicator biasanya menerima variabel dinamis dari State Logic (backend).
                          // Di sini angka 1.0 mensimulasikan kondisi ketika `currentSavings` sudah sama dengan atau lebih dari `targetPrice`.
                          const LinearProgressIndicator(
                            value: 1.0, // Representasi 100%
                            backgroundColor: Color(0xFF334155),
                            valueColor: AlwaysStoppedAnimation<Color>(
                              Color(0xFF10B981),
                            ),
                          ),

                          const SizedBox(height: 8.0),

                          // Row ini menggantikan teks "Saving..." biasa menjadi struktur ikon dan teks untuk penanda sukses.
                          Row(
                            children: const [
                              Icon(
                                Icons.check_circle,
                                size: 14,
                                color: Color(0xFF10B981),
                              ),
                              SizedBox(width: 4.0),
                              Text(
                                'Collected!',
                                style: TextStyle(
                                  fontSize: 12,
                                  fontWeight: FontWeight.bold,
                                  color: Color(0xFF10B981),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
