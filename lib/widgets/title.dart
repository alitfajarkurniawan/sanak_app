import 'package:flutter/material.dart';

class TitleWidget extends StatelessWidget {
  const TitleWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        // 1. Teks PETUALANGAN (Hijau)
        const CartoonText(
          text: 'PETUALANGAN',
          fontSize: 38,
          textColor: Color(0xFF81C784), // Hijau muda cerah
          strokeColor: Colors.white,
          strokeWidth: 8,
          shadowColor: Color(0xFF1B5E20), // Hijau tua untuk efek 3D bawah
        ),

        const SizedBox(height: 4),

        // 2. Teks SHOLAT (Warna-warni / Gradasi atau Pink cerah)
        // Di sini kita gunakan warna pink dominan yang kontras seperti di gambar
        const CartoonText(
          text: 'SHOLAT',
          fontSize: 64,
          textColor: Color(0xFFFF4081), // Pink cerah ceria
          strokeColor: Colors.white,
          strokeWidth: 10,
          shadowColor: Color(
            0xFF880E4F,
          ), // Pink tua / marun untuk efek 3D bawah
        ),

        const SizedBox(height: 4),

        // 3. Teks ANAK (Biru)
        const CartoonText(
          text: 'ANAK',
          fontSize: 46,
          textColor: Color(0xFF4FC3F7), // Biru langit cerah
          strokeColor: Colors.white,
          strokeWidth: 8,
          shadowColor: Color(0xFF0D47A1), // Biru tua untuk efek 3D bawah
        ),
      ],
    );
  }
}

/// Widget kustom untuk membuat teks gaya kartun dengan outline putih tebal dan bayangan 3D
class CartoonText extends StatelessWidget {
  final String text;
  final double fontSize;
  final Color textColor;
  final Color strokeColor;
  final double strokeWidth;
  final Color shadowColor;

  const CartoonText({
    super.key,
    required this.text,
    required this.fontSize,
    required this.textColor,
    required this.strokeColor,
    required this.strokeWidth,
    required this.shadowColor,
  });

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        // Lapisan 1: Efek Bayangan 3D di bagian bawah (di-offset ke bawah)
        Transform.translate(
          offset: const Offset(0, 5),
          child: Text(
            text,
            style: TextStyle(
              fontSize: fontSize,
              fontWeight: FontWeight.bold,
              fontFamily:
                  'balloon', // Gunakan font bubble/kartun milik Anda sendiri jika ada
              foreground:
                  Paint()
                    ..style = PaintingStyle.fill
                    ..color = shadowColor,
            ),
          ),
        ),

        // Lapisan 2: Garis Tepi (Stroke) Putih yang Tebal
        Text(
          text,
          style: TextStyle(
            fontStyle: FontStyle.normal,
            fontSize: fontSize,
            fontWeight: FontWeight.bold,
            fontFamily: 'balloon',
            foreground:
                Paint()
                  ..style = PaintingStyle.stroke
                  ..strokeWidth = strokeWidth
                  ..strokeCap = StrokeCap.round
                  ..strokeJoin = StrokeJoin.round
                  ..color = strokeColor,
          ),
        ),

        // Lapisan 3: Teks Utama (Warna di bagian dalam)
        Text(
          text,
          style: TextStyle(
            fontSize: fontSize,
            fontWeight: FontWeight.bold,
            fontFamily: 'ComicSans',
            color: textColor,
          ),
        ),
      ],
    );
  }
}
