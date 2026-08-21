import 'package:flame_audio/flame_audio.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:gap/gap.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:iconsax_plus/iconsax_plus.dart';
import 'package:sanak_app/page/berandaPageV2.dart';
import 'package:sanak_app/page/gamePilihGerakanPage.dart';
import 'package:sanak_app/page/gamePuzzleRukunPageV2.dart';
import 'package:sanak_app/page/gameTebakBacaanPage.dart';
import 'package:sanak_app/page/gameTiruGerakanPage.dart';
import 'package:sanak_app/functions/appSettings.dart';
import 'package:sanak_app/widgets/cartoonListile.dart';
import 'package:sizer/sizer.dart';

class ListGamePage extends StatefulWidget {
  final String nama;
  final String asalsekolah;
  final String idsiswa;
  const ListGamePage({
    super.key,
    required this.nama,
    required this.asalsekolah,
    required this.idsiswa,
  });

  @override
  State<ListGamePage> createState() => _ListGamePageState();
}

class _ListGamePageState extends State<ListGamePage> {
  bool isMuted = false;
  @override
  void initState() {
    super.initState();
    // _startBackgroundMusic();
    SystemChrome.setPreferredOrientations([
      DeviceOrientation.portraitUp,
      DeviceOrientation.portraitDown,
    ]);
  }

  // Future<void> _startBackgroundMusic() async {
  //   isMuted = !(await AppSettings.isSoundEnabled());
  //   if (isMuted) return;

  //   // Inisialisasi BGM
  //   FlameAudio.bgm.initialize();

  //   // Preload audio agar tidak ada delay saat diputar
  //   await FlameAudio.audioCache.load('backsound.mp3');

  //   // Putar musik secara looping
  //   FlameAudio.bgm.play('backsound.mp3', volume: 20);
  // }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // appBar: AppBar(backgroundColor: Colors.blue, elevation: 0,),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            // Define the colors for the gradient
            colors: [Colors.white, Colors.green],
            // Define where the gradient starts
            begin: Alignment.topLeft,
            // Define where the gradient ends
            end: Alignment.bottomRight,
          ),
          image: DecorationImage(
            image: AssetImage(
              "assets/png/listgamebg.png",
            ), // Use AssetImage for local files
            fit: BoxFit.cover, // Ensures the image covers the entire container
          ),
        ),
        child: Column(
          children: [
            Gap(3.h),
            Flexible(
              flex: 1,
              child: Container(
                margin: EdgeInsets.all(15.sp),
                width: double.infinity,
                child: Row(
                  children: [
                    InkWell(
                      onTap: () {
                        Navigator.pushReplacement(
                          context,
                          MaterialPageRoute(
                            builder:
                                (context) => BerandaPageV2(nama: widget.nama),
                          ),
                        );
                      },
                      child: const Icon(
                        IconsaxPlusLinear.arrow_left_2,
                        color: Colors.white,
                        size: 24,
                      ),
                    ),
                    Gap(2.w),
                    CircleAvatar(
                      radius: 20,
                      backgroundImage: AssetImage("assets/png/agam.png"),
                    ),
                    Gap(2.w),
                    Text(
                      "Hai, ${widget.nama}!",
                      style: GoogleFonts.fuzzyBubbles(
                        textStyle: TextStyle(
                          fontSize: 12.sp,
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            Gap(20.sp),
            Flexible(
              flex: 3,
              child: Column(
                children: [
                  InkWell(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder:
                              (context) => GamePilihGerakanPage(
                                nama: widget.nama,
                                asalsekolah: widget.asalsekolah,
                                idsiswa: widget.idsiswa,
                              ),
                        ),
                      );
                    },
                    child: CartoonListTile(
                      title: "Tebak Gerakan Sholat",
                      subtitle: "Menebak Gambar Gerakan Rukun Sholat",
                      bgColor: Colors.orange.shade400,
                      iconx: Icons.accessibility_new,
                    ),
                  ),
                  InkWell(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder:
                              (context) => GamePuzzleRukunPagev2(
                                nama: widget.nama,
                                asalsekolah: widget.asalsekolah,
                                idsiswa: widget.idsiswa,
                              ),
                        ),
                      );
                    },
                    child: CartoonListTile(
                      title: "Susun Puzzle",
                      subtitle: "Menyusun Urutan Rukun Sholat",
                      bgColor: Colors.blue.shade400,
                      iconx: IconsaxPlusBold.game,
                    ),
                  ),
                  // InkWell(
                  //   onTap: () {
                  //     Navigator.push(
                  //       context,
                  //       MaterialPageRoute(
                  //         builder:
                  //             (context) => GameTebakBacaanPage(
                  //               nama: widget.nama,
                  //               asalsekolah: widget.asalsekolah,
                  //             ),
                  //       ),
                  //     );
                  //   },
                  //   child: CartoonListTile(
                  //     title: "Menebak Bacaan",
                  //     subtitle: "Menebak Bacaan Pada Gerakan Sholat",
                  //     bgColor: Colors.green.shade400,
                  //     iconx: IconsaxPlusBold.microphone_2,
                  //   ),
                  // ),
                  // InkWell(
                  //   onTap: () {
                  //     Navigator.push(
                  //       context,
                  //       MaterialPageRoute(
                  //         builder: (context) => GameTiruGerakanPage(),
                  //       ),
                  //     );
                  //   },
                  //   child: CartoonListTile(
                  //     title: "Mengikuti Gerakan",
                  //     subtitle: "Mengikuti Gerakan Sholat Sampai Selesai",
                  //     bgColor: Colors.red.shade400,
                  //     iconx: IconsaxPlusBold.video_circle,
                  //   ),
                  // ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
