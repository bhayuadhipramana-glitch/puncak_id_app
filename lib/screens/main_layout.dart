import 'package:flutter/material.dart';

// Mengimpor file halaman-halaman utama
import 'home_screen.dart';
import 'add_post_screen.dart';
import 'gear_tracker_screen.dart';
import 'profile_screen.dart';

class MainLayout extends StatefulWidget {
  const MainLayout({super.key});

  @override
  State<MainLayout> createState() => _MainLayoutState();
}

class _MainLayoutState extends State<MainLayout> {
  int _selectedIndex = 0;

  final List<Widget> _pages = const [
    HomeScreen(),
    AddPostScreen(),
    GearTrackerScreen(),
    ProfileScreen(),
  ];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Menggunakan IndexedStack sangat penting di sini dibandingkan sekadar memanggil _pages[_selectedIndex].
      // Jika kita hanya memanggil _pages[_selectedIndex], Flutter akan menghancurkan dan membuat ulang
      // halaman setiap kali kita berpindah tab. Akibatnya, state atau kondisi pada halaman tersebut 
      // (seperti posisi scroll, input teks yang sedang diketik, atau form) akan hilang atau ter-reset.
      // IndexedStack menyusun semua halaman secara bertumpuk dan hanya menampilkan halaman yang sesuai dengan 
      // index yang aktif, sehingga state dari setiap halaman tetap dipertahankan (diretensi) di background.
      body: IndexedStack(
        index: _selectedIndex,
        children: _pages,
      ),
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        backgroundColor: const Color(0xFF1E293B),
        selectedItemColor: const Color(0xFF10B981),
        unselectedItemColor: const Color(0xFF94A3B8),
        currentIndex: _selectedIndex,
        onTap: _onItemTapped,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: 'Explore',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.add_circle_outline),
            label: 'Post',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.backpack),
            label: 'Gear',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person_outline),
            label: 'Profile',
          ),
        ],
      ),
    );
  }
}
