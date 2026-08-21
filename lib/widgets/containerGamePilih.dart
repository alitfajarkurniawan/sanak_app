import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:hexcolor/hexcolor.dart';
import 'package:sizer/sizer.dart';

class ContainerGameSoalPilih extends StatelessWidget {
  const ContainerGameSoalPilih({super.key, required this.ket});

  final String ket;

  @override
  Widget build(BuildContext context) {
    return Container(
      // color: Colors.yellowAccent,
      width: 85.w,
      height: 40.h,
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Stack(
          alignment: Alignment.topCenter,
          children: [
            // 1. Papan Utama (Papan Kayu & Konten Putih)
            Container(
              margin: const EdgeInsets.only(
                top: 25,
              ), // Memberi ruang untuk teks di atas yang menonjol
              decoration: BoxDecoration(
                color: Colors.brown, // Warna cokelat kayu untuk border luar
                borderRadius: BorderRadius.circular(24),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black38,
                    blurRadius: 10,
                    offset: const Offset(0, 6),
                  ),
                ],
              ),
              padding: const EdgeInsets.all(12), // Ketebalan "bingkai kayu"
              child: Container(
                padding: EdgeInsets.all(8.sp),
                width: double.infinity,
                height:
                    30.h, // Sesuaikan tinggi ideal untuk lanskap/tablet mini
                decoration: BoxDecoration(
                  color: HexColor(
                    "#FBEBCA",
                  ), // Warna krem/putih gading bagian dalam
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Center(
                  // Tempat menaruh gambar karakter anak perempuan ruku'
                  // Pastikan Anda sudah mendaftarkan aset gambar di pubspec.yaml
                  child: Text(
                    ket,
                    style: GoogleFonts.baloo2(
                      textStyle: TextStyle(
                        fontSize: 25.sp,
                        color: Colors.black87,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  // Image.asset(
                  //   'assets/png/iconbelajar/8.png',
                  //   height: 50.h,
                  //   fit: BoxFit.contain,
                  //   errorBuilder: (context, error, stackTrace) {
                  //     // Fallback jika gambar belum dimasukkan ke aset proyek
                  //     return const Icon(
                  //       Icons.person,
                  //       size: 100,
                  //       color: Colors.grey,
                  //     );
                  //   },
                  // ),
                ),
              ),
            ),

            // 2. Teks Judul dengan Efek Border Kontur (Stroke)
            Positioned(
              // top: 10,
              child: Stack(
                children: [
                  // Lapisan 1: Text Stroke Hitam/Cokelat Gelap (Outline)
                  Text(
                    'Pilih gambar Yang Betul',
                    style: GoogleFonts.baloo2(
                      textStyle: TextStyle(
                        fontSize: 20.sp,
                        color: Colors.orange,
                        fontWeight: FontWeight.bold,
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
