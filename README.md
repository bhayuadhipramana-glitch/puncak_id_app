# PuncakID - Mobile Application for Mountain Climbers

## 1. Deskripsi Proyek
PuncakID adalah aplikasi berbasis mobile yang dikembangkan secara khusus untuk memfasilitasi aktivitas pendaki gunung. Proyek ini disusun sebagai pemenuhan tugas Ujian Akhir Semester (UAS). Aplikasi ini dirancang untuk menyajikan antarmuka pengguna yang responsif, mengelola state secara efisien, serta terhubung dengan layanan backend secara asinkron untuk berbagai keperluan seperti eksplorasi momen pendakian dan manajemen inventaris.

## 2. Teknologi yang Digunakan (Tech Stack)
* **Mobile Framework:** Flutter (Dart)
* **Backend Platform:** Laravel REST API
* **Network Integration:** Ngrok Tunneling (untuk mengekspos *localhost* API ke jaringan publik)
* **HTTP Client:** Package `http` (untuk komunikasi data REST API)
* **Hardware API:** Package `image_picker` (untuk integrasi sensor kamera native)

## 3. Arsitektur & Fitur Implementasi
Pengembangan PuncakID menerapkan praktik arsitektur modern dalam lingkungan Flutter:
* **Authentication Flow:** Mengimplementasikan alur masuk pengguna (*Login* & *Register*) berbasis *Stack Navigation* (navigasi tumpukan) dasar.
* **Main Layout Management:** Menggunakan kombinasi `IndexedStack` dan `BottomNavigationBar` untuk memungkinkan perpindahan antarmuka tab secara efisien tanpa kehilangan *state* internal dari masing-masing halaman.
* **Live Data Fetching:** Menggunakan sinkronisasi data asinkron (*Asynchronous Rest API*) via endpoint `GET /api/posts`. Proses manajemen status (seperti *Loading*, *Error*, dan *Data*) ditangani sepenuhnya secara reaktif oleh *widget* `FutureBuilder`.
* **Hardware Sensor & File Upload:** Terintegrasi langsung dengan modul perangkat keras (kamera) menggunakan `ImagePicker`. Pengiriman entitas gambar (file biner) dan teks diproses menggunakan protokol `http.MultipartRequest` via endpoint HTTP POST.

## 4. Struktur Proyek
Arsitektur basis kode (codebase) disusun dengan memisahkan *layer* antarmuka (UI) dari *layer* logika bisnis:
| Direktori | Deskripsi Fungsional |
| :--- | :--- |
| `docs/` | Memuat aset desain, dokumentasi teknis, dan referensi sistem proyek. |
| `lib/screens/` | Direktori *presentation layer*; memuat seluruh komponen antarmuka pengguna (kumpulan *Stateless* dan *Stateful Widgets*). |
| `lib/services/` | Direktori *logic layer*; memuat fungsionalitas komunikasi jaringan seperti kelas `ApiService`. |

## 5. Panduan Instalasi dan Menjalankan Aplikasi
Berikut adalah langkah-langkah sistematis untuk mengompilasi dan menjalankan aplikasi PuncakID di lingkungan lokal:

1. **Unduh dan Sinkronisasi Dependensi:**
   Buka terminal (*command line*) tepat di dalam direktori akar proyek PuncakID, kemudian jalankan:
   ```bash
   flutter pub get
   ```
2. **Koneksi Perangkat Fisik / Virtual:**
   Pastikan perangkat Android atau iOS fisik Anda terhubung melalui kabel, dan fitur **USB Debugging** telah diaktifkan di *Developer Options*. Alternatifnya, nyalakan Android Emulator atau iOS Simulator yang tersedia.
3. **Kompilasi Kode:**
   Lakukan *build* dan eksekusi program ke dalam perangkat target dengan menjalankan perintah:
   ```bash
   flutter run
   ```
