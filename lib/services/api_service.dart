import 'dart:convert';
import 'dart:io';
import 'package:http/http.dart' as http;

class ApiService {
  static const String baseUrl =
      'https://tactless-fraction-uninstall.ngrok-free.dev/api';

  Future<List<dynamic>> fetchPosts() async {
    try {
      final url = Uri.parse('$baseUrl/posts');

      // Melakukan HTTP GET request ke endpoint untuk mengambil daftar post
      final response = await http.get(url);

      if (response.statusCode == 200) {
        // Menguraikan respons teks berformat JSON menjadi objek List Dart
        return jsonDecode(response.body);
      } else {
        throw Exception('Gagal memuat posts: ${response.statusCode}');
      }
    } catch (e) {
      // Validasi error jika API gagal dimuat (misal: koneksi terputus/SocketException)
      throw Exception('Terjadi kesalahan jaringan: $e');
    }
  }

  Future<bool> uploadPost(String title, File imageFile) async {
    try {
      final url = Uri.parse('$baseUrl/posts');

      // Menggunakan MultipartRequest karena gambar merupakan file biner, bukan teks biasa.
      // MultipartRequest memfasilitasi pengiriman form data yang berisi gabungan teks dan file.
      var request = http.MultipartRequest('POST', url);

      request.fields['title'] = title;

      // Memasukkan file biner gambar ke dalam form field 'imageFile'
      request.files.add(
        await http.MultipartFile.fromPath('imageFile', imageFile.path),
      );

      var response = await request.send();

      if (response.statusCode == 200 || response.statusCode == 201) {
        return true;
      } else {
        return false;
      }
    } catch (e) {
      // Jika request.send() gagal karena internet mati, hindari crash (unhandled exception)
      // dan kembalikan false agar UI bisa menampilkan SnackBar gagal.
      return false;
    }
  }
}
