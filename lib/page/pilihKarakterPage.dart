import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:sanak_app/widgets/pilihkarakterCard.dart';
import 'package:sizer/sizer.dart';
import 'package:hexcolor/hexcolor.dart';

class PilihKarakterPage extends StatefulWidget {
  final String nama;
  const PilihKarakterPage({super.key, required this.nama});

  @override
  State<PilihKarakterPage> createState() => _PilihKarakterPageState();
}

class _PilihKarakterPageState extends State<PilihKarakterPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          // gradient: LinearGradient(
          //   // Define the colors for the gradient
          //   colors: [Colors.white, Colors.green],
          //   // Define where the gradient starts
          //   begin: Alignment.topLeft,
          //   // Define where the gradient ends
          //   end: Alignment.bottomRight,
          // ),
          image: DecorationImage(
            image: AssetImage(
              "assets/jpg/karakter_page.png",
            ), // Use AssetImage for local files
            fit: BoxFit.cover, // Ensures the image covers the entire container
          ),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              "Pilih Teman Belajar Mu, ${widget.nama}!",
              style: GoogleFonts.fuzzyBubbles(
                textStyle: TextStyle(
                  fontSize: 20.sp,
                  color: HexColor("#FFCD64"),
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            Gap(2.h),
            PilihKarakterCard(
              imagePath: "assets/png/agam.png",
              name: "Naka",
              ket:
                  "Naka adalah karakter yang ceria dan penuh semangat. Dia selalu siap untuk menjadi teman mu dalam belajar Sholat",
            ),
            Gap(10.h),
            PilihKarakterCard(
              imagePath: "assets/png/inong.png",
              name: "Sana",
              ket:
                  "Sana adalah karakter yang pintar dan kreatif. Dia selalu siap untuk menjadi teman mu dalam belajar Sholat",
            ),
          ],
        ),
      ),
    );
  }
}
