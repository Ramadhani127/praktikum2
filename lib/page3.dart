import 'package:flutter/material.dart';

class Page3 extends StatelessWidget {
  const Page3({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    return Stack(
      children: [
       

        SafeArea(
          child: Column(
            children: [
              const SizedBox(height: 20),
              
              // Teks Profile
              const Text(
                'Profile',
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  fontFamily: 'serif', // Memberikan kesan font klasik seperti di gambar
                ),
              ),
              const SizedBox(height: 40),
              
              Container(
                width: 110,
                height: 110,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: Colors.white, // Latar belakang lingkaran putih
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.1),
                      blurRadius: 10,
                      spreadRadius: 2,
                      offset: const Offset(0, 3),
                    ),
                  ],
                ),
                clipBehavior: Clip.antiAlias,
                child: Image.asset(
                  'assets/images/profil.jpg',
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) => const Icon(
                    Icons.person_outline,
                    size: 65,
                    color: Color(0xFF42A5F5),
                  ),
                ),
              ),
              const SizedBox(height: 50),
              
              const Divider(height: 1, thickness: 1, color: Colors.black26),
              _buildProfileItem(Icons.person_outline, 'Muhammad Ramadhani Putra'),
              _buildProfileItem(Icons.call_outlined, '1462300127'),
              _buildProfileItem(Icons.email_outlined, 'Ramadhan@gmail.com'),
              _buildProfileItem(Icons.location_on_outlined, 'Surabaya'),
              _buildProfileItem(Icons.camera_alt_outlined, 'pab2026'), 
            ],
          ),
        ),
      ],
    );
  }
  
  Widget _buildProfileItem(IconData? icon, String text) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 40.0, vertical: 15.0),
          child: Row(
            children: [
              // Jika ada ikon tampilkan, jika null beri spasi kosong agar teks tetap sejajar
              if (icon != null)
                Icon(icon, color: const Color(0xFF42A5F5), size: 28)
              else
                const SizedBox(width: 28), 
              
              const SizedBox(width: 20), // Jarak ikon ke teks
              
              Text(
                text,
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  fontFamily: 'serif', // Menyesuaikan dengan gaya font di gambar
                ),
              ),
            ],
          ),
        ),
        const Divider(height: 1, thickness: 1, color: Colors.black26), // Garis bawah tiap baris
      ],
    );
  }
}