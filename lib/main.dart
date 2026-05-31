import 'package:flutter/material.dart';
import 'page.dart'; // Mengimpor berkas page.dart
import 'page2.dart';
import 'page3.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Tugas Aktivitas 1',
      theme: ThemeData(
        primarySwatch: Colors.green,
      ),
      home: const MainNavBar(),
    );
  }
}

class MainNavBar extends StatefulWidget {
  const MainNavBar({super.key});

  @override
  State<MainNavBar> createState() => _MainNavBarState();
}

class _MainNavBarState extends State<MainNavBar> {
  int _selectedIndex = 0;

  List<Widget> _pages(onTabChange) => [
    WelcomePage(onTabChange: onTabChange),
    Page2(),
    const Page3(),
  ];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _pages((int idx) {
        setState(() {
          _selectedIndex = idx;
        });
      })[_selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: const Color(0xFF222B38), // Warna gelap navigasi bar
        selectedItemColor: Colors.white, // Warna ikon/teks terpilih
        unselectedItemColor: Colors.grey, // Warna ikon/teks tidak terpilih
        currentIndex: _selectedIndex,
        onTap: _onItemTapped,
        type: BottomNavigationBarType.fixed,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home, size: 30),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.menu_book, size: 30), // Menggunakan ikon buku terbuka
            label: 'Book',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person, size: 30),
            label: 'Profile',
          ),
        ],
      ),
    );
  }
}