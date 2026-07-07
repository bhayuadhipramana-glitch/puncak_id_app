import 'package:flutter/material.dart';
import '../services/api_service.dart';

// StatelessWidget digunakan karena halaman Home/Feed ini difokuskan pada perenderan UI statis.
// (Meskipun ada FutureBuilder, state internalnya dikelola oleh snapshot dari FutureBuilder, bukan oleh class ini secara manual).
class HomeScreen extends StatelessWidget {
  const HomeScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    // Scaffold adalah struktur tata letak dasar visual untuk Material Design.
    // Memberikan warna latar belakang utama (Dark Mode) untuk halaman beranda.
    return Scaffold(
      backgroundColor: const Color(0xFF0F172A),
      // SafeArea menjaga agar konten tidak tertutup oleh area sistem perangkat (seperti status bar atau notch/poni HP).
      body: SafeArea(
        // Column menyusun widget secara vertikal: Custom Header di bagian atas, dan List Feed di bawahnya.
        child: Column(
          children: [
            // Padding digunakan untuk memberikan jarak (ruang bernapas) di sekeliling area header.
            Padding(
              padding: const EdgeInsets.all(16.0),
              // Row menyusun elemen header secara horizontal: teks judul di kiri, avatar di kanan.
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  // Text menampilkan judul halaman sesuai panduan typography Dark Mode.
                  const Text(
                    'Explore Puncak',
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFFF8FAFC),
                    ),
                  ),

                  // CircleAvatar adalah widget bawaan Flutter untuk menampilkan foto profil berbentuk lingkaran sempurna.
                  const CircleAvatar(
                    radius: 20,
                    backgroundColor: Color(0xFF1E293B),
                    child: Icon(Icons.person, color: Color(0xFF94A3B8)),
                  ),
                ],
              ),
            ),

            // Expanded memastikan daftar postingan akan membentang dan mengisi seluruh sisa ruang vertikal layar.
            Expanded(
              // FutureBuilder adalah widget ajaib di Flutter yang bisa 'mendengarkan' status dari sebuah fungsi asynchronous (Future).
              // Konsep ini sangat krusial di ujian: alih-alih kita membuat State manual (isLoading, isError, hasData),
              // FutureBuilder secara otomatis membungkus semua logic perubahan state tersebut di dalam objek 'snapshot'.
              child: FutureBuilder<List<dynamic>>(
                future: ApiService().fetchPosts(),
                builder: (context, snapshot) {
                  // ConnectionState.waiting menandakan bahwa request HTTP sedang berjalan ke server (sedang loading).
                  // Ini adalah fase "menunggu balasan". Di fase ini, kita WAJIB memberikan indikator visual kepada user
                  // agar mereka tahu aplikasi tidak hang/freeze melainkan sedang memproses koneksi.
                  if (snapshot.connectionState == ConnectionState.waiting) {
                    return const Center(
                      child: CircularProgressIndicator(
                        color: Color(0xFF10B981),
                      ),
                    );
                  }

                  if (snapshot.hasError) {
                    return const Center(
                      child: Text(
                        'Gagal terhubung ke server backend',
                        style: TextStyle(color: Colors.white),
                      ),
                    );
                  }

                  // snapshot.hasData menandakan bahwa server merespons dengan sukses (HTTP 200) DAN membawa payload (data).
                  // Di titik ini, kita bisa membongkar isi tas data tersebut (snapshot.data) lalu menampilkannya ke UI.
                  // Pengecekan hasData membebaskan kita dari error 'NullPointerException' (karena dipastikan datanya ada).
                  if (snapshot.hasData) {
                    final list = snapshot.data!;

                    if (list.isEmpty) {
                      return const Center(
                        child: Text(
                          'Belum ada momen pendakian',
                          style: TextStyle(color: Colors.white),
                        ),
                      );
                    }

                    // ListView.builder SANGAT PENTING digunakan alih-alih ListView biasa karena:
                    // ListView biasa merender semua item sekaligus di memori.
                    // ListView.builder hanya merender item yang sedang terlihat di layar saja (Lazy Loading),
                    // sehingga sangat efisien dalam penggunaan memori dan menjadi standar wajib untuk list dari API.
                    return ListView.builder(
                      itemCount: list.length,
                      itemBuilder: (context, index) {
                        final item = list[index];
                        final title = item['nama'] ?? item['title'] ?? 'Tanpa Judul';
                        final createdAt = item['created_at'] ?? 'Waktu tidak diketahui';
                        final imageUrl = item['foto_url'] ?? '';

                        // Card digunakan sebagai wadah (container material) untuk membungkus satu entitas data (postingan).
                        return Card(
                          color: const Color(0xFF1E293B),
                          margin: const EdgeInsets.symmetric(
                            horizontal: 16.0,
                            vertical: 8.0,
                          ),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12.0),
                          ),
                          // ClipRRect memotong widget anaknya agar mengikuti sudut melengkung Card.
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(12.0),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.stretch,
                              children: [
                                if (imageUrl.isNotEmpty)
                                  Image.network(
                                    imageUrl,
                                    height: 180,
                                    fit: BoxFit.cover,
                                    errorBuilder: (context, error, stackTrace) {
                                      // errorBuilder dipanggil otomatis jika gambar gagal di-load 
                                      // (misal server Ngrok mati atau link URL rusak)
                                      return Container(
                                        height: 180,
                                        color: const Color(0xFF334155),
                                        child: const Center(
                                          child: Icon(
                                            Icons.image_not_supported_outlined,
                                            color: Color(0xFF94A3B8),
                                            size: 48,
                                          ),
                                        ),
                                      );
                                    },
                                  )
                                else
                                  Container(
                                    height: 180,
                                    color: const Color(0xFF334155),
                                    child: const Center(
                                      child: Icon(
                                        Icons.image_outlined,
                                        color: Color(0xFF94A3B8),
                                        size: 48,
                                      ),
                                    ),
                                  ),
                                
                                Padding(
                                  padding: const EdgeInsets.all(16.0),
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        title,
                                        style: const TextStyle(
                                          fontSize: 18,
                                          fontWeight: FontWeight.bold,
                                          color: Color(0xFFF8FAFC),
                                        ),
                                      ),
                                      const SizedBox(height: 4.0),
                                      Text(
                                        createdAt,
                                        style: const TextStyle(
                                          fontSize: 12,
                                          color: Color(0xFF94A3B8),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                        );
                      },
                    );
                  }

                  // Default empty box jika tidak masuk ke blok mana pun
                  return const SizedBox();
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
