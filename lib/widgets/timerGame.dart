import 'package:flutter/material.dart';

Widget buildCircularTimer(double animationValue, int currentSeconds) {
  return Stack(
    alignment: Alignment.center,
    children: [
      // Lingkaran Background / Border
      Container(
        width: 60,
        height: 60,
        decoration: const BoxDecoration(
          color: Color(0xff4A2E1B), // Senada dengan outline game
          shape: BoxShape.circle,
        ),
      ),
      // Progress Lingkaran
      SizedBox(
        width: 50,
        height: 50,
        child: CircularProgressIndicator(
          value: animationValue, // Nilai dari AnimationController (0.0 - 1.0)
          strokeWidth: 6,
          backgroundColor: Colors.grey[300],
          valueColor: AlwaysStoppedAnimation<Color>(
            animationValue < 0.5 ? Colors.red : Colors.orange,
          ),
        ),
      ),
      // Teks Angka Detik di Tengah
      Text(
        currentSeconds >= 10 ? '10' : "$currentSeconds",
        style: const TextStyle(
          fontFamily: 'LilitaOne', // Gunakan font tebal kartun pilihanmu
          fontSize: 20,
          color: Colors.white,
          fontWeight: FontWeight.bold,
        ),
      ),
    ],
  );
}
