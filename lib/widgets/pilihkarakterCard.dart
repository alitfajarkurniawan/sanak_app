import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:sanak_app/page/berandaPageV2.dart';
import 'package:sanak_app/page/sanakMainScreen.dart';
import 'package:sanak_app/widgets/buttonKarakter.dart';
import 'package:sizer/sizer.dart';

class PilihKarakterCard extends StatelessWidget {
  const PilihKarakterCard({
    super.key,
    required this.imagePath,
    required this.name,
    required this.ket,
  });

  final String imagePath;
  final String name;
  final String ket;

  @override
  Widget build(BuildContext context) {
    return Container(
      // Background utama layar (degradasi warna biru/toska tua)
      decoration: const BoxDecoration(
        // gradient: LinearGradient(
        //   colors: [Color(0xFF0F3042), Color(0xFF1D5A73)],
        //   begin: Alignment.bottomCenter,
        //   end: Alignment.topCenter,
        // ),
      ),
      child: Center(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 16.0),
          child: Stack(
            alignment: Alignment.center,
            clipBehavior: Clip.none,
            children: [
              // --- 1. KOTAK BINGKAI EMAS (BACKGROUND UTAMA) ---
              Container(
                width: double.infinity,
                height: 280,
                margin: EdgeInsets.only(
                  left: 40,
                ), // Memberi ruang untuk karakter di kiri
                decoration: BoxDecoration(
                  color: const Color(0xFFFCECD3), // Warna krem di dalam bingkai
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(
                    color: const Color(0xFFC9923B), // Warna emas bingkai
                    width: 8,
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black12,
                      blurRadius: 10,
                      offset: Offset(0, 5),
                    ),
                  ],
                ),
              ),

              // --- 2. TEKS JUDUL (DI ATAS BINGKAI) ---
              Positioned(
                top: 20,
                right: 40,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Text(
                      name,
                      style: TextStyle(
                        fontSize: 26,
                        fontWeight: FontWeight.bold,
                        color: const Color(0xFFFFD700), // Warna Kuning Emas
                        shadows: [
                          Shadow(
                            offset: const Offset(2, 2),
                            blurRadius: 3.0,
                            color: Colors.black12,
                          ),
                        ],
                      ),
                    ),
                    Container(
                      width: 50.w,
                      height: 20.h,
                      child: Text(
                        ket,
                        style: GoogleFonts.fuzzyBubbles(
                          textStyle: TextStyle(
                            fontSize: 15.sp,

                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              // --- 3. KARAKTER ANIMASI (DI SISI KIRI) ---
              Positioned(
                left: -10,
                bottom: -20,
                child: Image.asset(
                  imagePath, // Ganti dengan path gambar karakter Anda
                  height: 320,
                  fit: BoxFit.contain,
                ),
              ),

              // --- 4. TOMBOL "PILIH" (DI KANAN BAWAH) ---
              Positioned(
                right: 30,
                bottom: -20,
                child: ButtonKarakter(
                  onPressed: () {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(
                        builder: (context) => BerandaPageV2(nama: name),
                      ),
                    );
                    // Aksi saat tombol "PILIH" ditekan
                    // Misalnya, navigasi ke halaman berikutnya atau menyimpan pilihan karakter
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
