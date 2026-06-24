import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:sizer/sizer.dart';

class ButtonKarakter extends StatelessWidget {
  final VoidCallback onPressed;

  const ButtonKarakter({super.key, required this.onPressed});

  @override
  Widget build(BuildContext context) {
    return Container(
      // Bungkus dengan Container untuk menerapkan efek warna gradasi (Gradient)
      // karena ElevatedButton standar tidak mendukung linear gradient secara langsung pada properti backgroundColor.
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [
            Color(0xFFB97533), // Cokelat terang (atas)
            Color(0xFF864A1B), // Cokelat tua (bawah)
          ],
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
        ),
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: Colors.black54,
            blurRadius: 6,
            offset: const Offset(0, 4), // Efek drop shadow ke bawah
          ),
        ],
      ),
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          // Membuat background tombol transparan agar warna gradasi dari Container yang muncul
          backgroundColor: Colors.transparent,
          shadowColor:
              Colors
                  .transparent, // Menghilangkan shadow bawaan material agar tidak tabrakan

          padding: const EdgeInsets.symmetric(horizontal: 44, vertical: 14),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(
              24,
            ), // Menyelaraskan kelengkungan sudut dengan Container
            side: const BorderSide(
              color: Color(0xFFE5A962), // Warna border krem/emas muda
              width: 3.5,
            ),
          ),
          // Efek animasi splash saat tombol ditekan
          foregroundColor: Colors.white10,
        ),
        child: Text(
          'PILIH',
          style: GoogleFonts.fuzzyBubbles(
            textStyle: TextStyle(
              fontSize: 18.sp,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
        ),
      ),
    );
  }
}
