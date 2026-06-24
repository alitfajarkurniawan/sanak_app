import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

class CartoonButtonV2 extends StatelessWidget {
  final VoidCallback onPressed;
  final String title;
  final IconData icon;
  final Color color1;
  final Color color2;
  final Color linecolor;
  final Color linefontcolor;

  const CartoonButtonV2({
    super.key,
    required this.onPressed,
    required this.title,
    required this.icon,
    required this.color1,
    required this.color2,
    required this.linecolor,
    required this.linefontcolor,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 90.w,
      margin: EdgeInsets.all(10.sp),
      // 1. OUTLINE PUTIH PALING LUAR
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(100), // Membuat bentuk kapsul
        boxShadow: [
          // Efek drop shadow lembut di bawah tombol
          BoxShadow(
            color: Colors.black45,
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      padding: const EdgeInsets.all(5.0), // Ketebalan outline putih
      child: Container(
        // 2. BORDER BIRU TUA DI DALAM OUTLINE PUTIH
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(100),
          border: Border.all(
            color: linecolor, // Biru tua pembatas
            width: 2.5,
          ),
          // 3. GRADASI WARNA TOMBOL (Biru muda ke biru cerah)
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              color1, // Biru muda atas
              color2, // Biru bawah
            ],
          ),
        ),
        child: InkWell(
          onTap: onPressed,
          borderRadius: BorderRadius.circular(100),
          child: Padding(
            padding: const EdgeInsets.symmetric(
              vertical: 12.0,
              horizontal: 24.0,
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // 4. IKON KERAN AIR
                // Ganti dengan Image.asset('assets/keran.png') jika Anda punya aset gambar sendiri
                Icon(
                  icon, // Menggunakan ikon air bawaan sebagai placeholder
                  color: Colors.white,
                  size: 36,
                ),

                const SizedBox(width: 16),

                // 5. TEKS "WUDHU YUK!" DENGAN OUTLINE HITAM/BIRU TUA
                Stack(
                  children: [
                    // Lapisan teks belakang (Garis Tepi)
                    Text(
                      title,
                      style: TextStyle(
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                        fontFamily:
                            'ComicSans', // Sesuaikan font kartun Anda jika ada
                        foreground:
                            Paint()
                              ..style = PaintingStyle.stroke
                              ..strokeWidth = 6
                              ..strokeCap = StrokeCap.round
                              ..strokeJoin = StrokeJoin.round
                              ..color =
                                  linefontcolor, // Outline teks biru tua pekat
                      ),
                    ),
                    // Lapisan teks depan (Warna putih di dalam)
                    Text(
                      title,
                      style: TextStyle(
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                        fontFamily: 'ComicSans',
                        color: Colors.white,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
