import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import '../services/api_service.dart';

// StatefulWidget digunakan karena halaman ini sekarang memiliki state (keadaan) yang bisa berubah-ubah.
// Keadaan tersebut meliputi file gambar yang dipilih, teks yang diketik, dan status loading saat upload.
class AddPostScreen extends StatefulWidget {
  const AddPostScreen({Key? key}) : super(key: key);

  @override
  State<AddPostScreen> createState() => _AddPostScreenState();
}

class _AddPostScreenState extends State<AddPostScreen> {
  File? _selectedImage;
  final TextEditingController _titleController = TextEditingController();
  bool _isLoading = false;

  Future<void> _openCamera() async {
    try {
      // ImagePicker adalah fungsi asinkron (membutuhkan waktu) untuk memanggil API kamera perangkat keras HP.
      // Variabel picker dideklarasikan untuk membuat jembatan ke hardware kamera.
      final picker = ImagePicker();
      final pickedFile = await picker.pickImage(source: ImageSource.camera);

      if (pickedFile != null) {
        // setState WAJIB digunakan setiap kali kita mengubah nilai variabel (state) yang berdampak langsung pada perubahan visual (UI).
        // Dalam hal ini, ketika _selectedImage terisi, kita memberitahu Flutter untuk membangun ulang (rebuild) layar agar gambar tampil.
        setState(() {
          _selectedImage = File(pickedFile.path);
        });
      }
    } catch (e) {
      // PERBAIKAN: Menangkap exception jika user menolak permission kamera atau terjadi error hardware
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Gagal mengakses kamera: Pastikan izin kamera telah diberikan. ($e)')),
      );
    }
  }

  Future<void> _submitPost() async {
    // Validasi Logika: Memastikan bahwa data yang di-submit tidak boleh kosong.
    // Validasi ini sangat krusial di sisi klien (frontend) untuk mencegah error pada server akibat data (Payload) kosong/null.
    if (_titleController.text.isEmpty || _selectedImage == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Judul dan gambar tidak boleh kosong!')),
      );
      return; // Berhenti eksekusi fungsi jika data belum lengkap
    }

    // setState memicu rebuild UI untuk menampilkan animasi indikator loading (CircularProgressIndicator) pada tombol.
    // Hal ini memberi feedback visual ke user bahwa request sedang diproses, sehingga user tidak menekan tombol berulang kali.
    setState(() {
      _isLoading = true;
    });

    final success = await ApiService().uploadPost(
      _titleController.text,
      _selectedImage!,
    );

    // Setelah proses HTTP request selesai (menunggu dari server), ubah kembali state loading menjadi false.
    setState(() {
      _isLoading = false;
    });

    if (success) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Berhasil mengunggah postingan!')),
      );
      if (mounted) {
        Navigator.pop(context); // Kembali ke halaman sebelumnya jika berhasil
      }
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Gagal mengunggah postingan. Silakan coba lagi.')),
      );
    }
  }

  @override
  void dispose() {
    _titleController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // Scaffold memberikan kanvas dasar Material Design dengan warna latar belakang gelap (Dark Mode).
    return Scaffold(
      backgroundColor: const Color(0xFF0F172A),
      // SafeArea berfungsi menghindari area perangkat keras (seperti notch/poni layar dan status bar)
      // agar UI tidak tertimpa dan tetap terlihat rapi di berbagai jenis layar HP.
      body: SafeArea(
        // SingleChildScrollView WAJIB ada di halaman yang memuat form input (TextFormField).
        // Tujuannya agar ketika pengguna menekan kolom input dan keyboard virtual muncul dari bawah,
        // seluruh isi halaman dapat di-scroll ke atas sehingga tidak terjadi error "Bottom Overflow".
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16.0),
          // Column menyusun seluruh elemen halaman secara vertikal: header, kamera, input, dan tombol.
          // CrossAxisAlignment.stretch memaksa child element (seperti tombol dan garis) selebar layar.
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Row digunakan untuk menyusun elemen header secara berdampingan (kiri ke kanan).
              Row(
                children: [
                  // IconButton adalah widget khusus untuk icon yang memiliki efek ditekan/splash.
                  // Di sini digunakan sebagai tombol Back untuk mendestroy (pop) halaman dari tumpukan navigasi.
                  IconButton(
                    icon: const Icon(Icons.arrow_back, color: Colors.white),
                    onPressed: () {
                      Navigator.pop(context);
                    },
                  ),
                  const SizedBox(width: 8.0),
                  // Text menampilkan judul halaman dengan typography tebal dan warna terang.
                  const Text(
                    'Bagikan Momen',
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFFF8FAFC),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 32.0),

              // GestureDetector KHUSUS digunakan untuk membungkus Container gambar ini agar
              // area Container yang aslinya statis (benda mati) berubah menjadi interaktif.
              // Dengan widget ini, aplikasi bisa menangkap aksi 'Tap/Klik' dari layar sentuh HP.
              GestureDetector(
                onTap: _openCamera,
                // Container berfungsi sebagai kotak visual untuk area placeholder (pengganti) kamera atau penampil gambar.
                child: Container(
                  height: 220,
                  width: double.infinity, // Memaksa lebar memenuhi area layar yang tersedia
                  decoration: BoxDecoration(
                    color: const Color(0xFF1E293B),
                    borderRadius: BorderRadius.circular(12.0),
                    // Border tipis memberikan batas tegas (outline) pada kotak meskipun berada di background gelap.
                    border: Border.all(
                      color: Colors.grey.withOpacity(0.3),
                      width: 1.0,
                    ),
                  ),
                  clipBehavior: Clip.hardEdge, // Memotong gambar yang melebihi batas border radius
                  child: _selectedImage != null
                      ? Image.file(
                          _selectedImage!,
                          fit: BoxFit.cover, // Memastikan gambar menutupi seluruh area Container tanpa mengubah rasio aspek
                        )
                      : Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: const [
                            // Icon merepresentasikan fungsi buka kamera menggunakan warna Emerald Green.
                            Icon(
                              Icons.camera_alt_outlined,
                              size: 64,
                              color: Color(0xFF10B981),
                            ),
                            SizedBox(height: 12.0),
                            // Text memberikan panduan aksi (call-to-action) kepada pengguna bahwa kotak ini bisa di-klik.
                            Text(
                              'Tap to open camera',
                              style: TextStyle(
                                color: Color(0xFF94A3B8),
                                fontSize: 14,
                              ),
                            ),
                          ],
                        ),
                ),
              ),

              const SizedBox(height: 32.0),

              // TextFormField digunakan untuk menampung ketikan teks dari pengguna (judul post).
              TextFormField(
                controller: _titleController,
                style: const TextStyle(color: Color(0xFFF8FAFC)),
                decoration: InputDecoration(
                  filled: true,
                  fillColor: const Color(0xFF1E293B),
                  labelText: 'Nama / Judul Post',
                  labelStyle: const TextStyle(color: Color(0xFF94A3B8)),
                  // Icon diletakkan di dalam input untuk memberikan isyarat visual (visual cue) mengenai kolom tersebut.
                  prefixIcon: const Icon(
                    Icons.text_fields,
                    color: Color(0xFF94A3B8),
                  ),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8.0),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),

              const SizedBox(height: 48.0),

              // ElevatedButton berfungsi sebagai tombol eksekusi (Submit) utama di halaman ini.
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF10B981),
                  padding: const EdgeInsets.symmetric(vertical: 16.0),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8.0),
                  ),
                ),
                onPressed: _isLoading ? null : _submitPost, // Nonaktifkan tombol saat loading
                // Text memberikan penanda tegas bahwa tombol ini akan melakukan pengunggahan data atau menampikan indikator loading.
                child: _isLoading
                    ? const SizedBox(
                        height: 24,
                        width: 24,
                        child: CircularProgressIndicator(
                          color: Colors.white,
                          strokeWidth: 3.0,
                        ),
                      )
                    : const Text(
                        'Unggah ke Server',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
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
