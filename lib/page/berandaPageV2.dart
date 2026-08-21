import 'dart:convert';

import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:hexcolor/hexcolor.dart';
import 'package:iconsax_plus/iconsax_plus.dart';
import 'package:sanak_app/page/belajarPage.dart';
import 'package:sanak_app/page/belajarWudhuPage.dart';
import 'package:sanak_app/page/checkInPage.dart';
import 'package:sanak_app/page/listGamePage.dart';
import 'package:sanak_app/page/profilPage.dart';
import 'package:sanak_app/page/pengaturanPage.dart';
import 'package:sanak_app/functions/appSettings.dart';
import 'package:sanak_app/functions/appAudio.dart';
import 'package:sanak_app/widgets/cartoonBUttonV2.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:sizer/sizer.dart';

class BerandaPageV2 extends StatefulWidget {
  final String nama;
  const BerandaPageV2({super.key, required this.nama});

  @override
  State<BerandaPageV2> createState() => _BerandaPageV2State();
}

class _BerandaPageV2State extends State<BerandaPageV2> {
  bool isMuted = false;
  final AudioPlayer _audioPlayer = AudioPlayer();
  // String _avatarUrl =
  //     'https://firebasestorage.googleapis.com/v0/b/sanak-app.firebasestorage.app/o/1.png?alt=media&token=795123f6-f908-4e5b-872a-d677076093ea';
  String _avatarUrl = '';

  String? _avatarBase64;
  String? asalsekolah;
  String? idsiswa;
  @override
  void initState() {
    super.initState();
    AppAudio.register(_audioPlayer);
    _initializeAudio();
    getPref();
  }

  Future<void> _initializeAudio() async {
    isMuted = !(await AppSettings.isSoundEnabled());
    if (!isMuted) await _startBackgroundMusic();
  }

  void getPref() async {
    String nama = widget.nama;
    // loading();
    final prefs = await SharedPreferences.getInstance();
    final String? xnama = prefs.getString('nama');
    final String? xiddoc = prefs.getString('iddoc');
    final String? xurlavatr = prefs.getString('urlavatar');
    final String? xsekolah = prefs.getString('sekolah');

    setState(() {
      // uid = xuid.toString();
      nama = xnama.toString();
      asalsekolah = xsekolah;
      idsiswa = xiddoc;
      // _avatarUrl =
      //     xurlavatr ??
      //     "https://firebasestorage.googleapis.com/v0/b/sanak-app.firebasestorage.app/o/1.png?alt=media&token=795123f6-f908-4e5b-872a-d677076093ea";
    });
  }

  Future<void> _startBackgroundMusic() async {
    if (isMuted) return;

    try {
      await _audioPlayer.stop();
      await _audioPlayer.play(AssetSource('audio/backsound.mp3'));
      await _audioPlayer.setReleaseMode(ReleaseMode.loop);
      await _audioPlayer.setVolume(0.2);
    } catch (e) {
      debugPrint('Gagal memutar background audio: $e');
    }
  }

  Future<void> _stopBackgroundMusic() async {
    try {
      await _audioPlayer.stop();
    } catch (e) {
      debugPrint('Gagal menghentikan background audio: $e');
    }
  }

  @override
  void dispose() {
    _stopBackgroundMusic();
    AppAudio.unregister(_audioPlayer);
    _audioPlayer.dispose();
    super.dispose();
  }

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
              "assets/png/back1.png",
            ), // Use AssetImage for local files
            fit: BoxFit.cover, // Ensures the image covers the entire container
          ),
        ),
        child: Column(
          children: [
            // Gap(2.h),
            Flexible(
              flex: 1,
              child: Container(
                margin: EdgeInsets.all(15.sp),
                width: double.infinity,
                child: Row(
                  children: [
                    SizedBox(
                      width: 10.w,
                      height: 5.h,
                      child: Container(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(15.sp),
                          color: Colors.amber[600],
                        ),
                        child: Center(
                          child: Text("👦", style: TextStyle(fontSize: 22.sp)),
                        ),
                      ),
                      // ClipOval(

                      //   child: Text("👦", style: TextStyle(fontSize: 20.sp)),
                      // _avatarUrl != null
                      //     ? Image.network(
                      //       _avatarUrl!,
                      //       fit: BoxFit.cover,
                      //       width: 110,
                      //       height: 110,
                      //     )
                      //     : Text("👦"),
                      // ),
                    ),
                    Gap(2.w),
                    Text(
                      "Hai, ${widget.nama}!",
                      style: GoogleFonts.exo(
                        textStyle: TextStyle(
                          fontSize: 18.sp,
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
                  CartoonButtonV2(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder:
                              (context) => BelajarWudhuPage(
                                nama: widget.nama,
                                asalsekolah: asalsekolah!,
                                idsiswa: idsiswa.toString(),
                              ),
                        ),
                      );
                    },
                    title: "Belajar Wudhu",
                    icon: Icons.water_drop,
                    color1: Color(0xFF4FC3F7),
                    color2: Color(0xFF0288D1),
                    linecolor: Color(0xFF0D47A1),
                    linefontcolor: Color(0xFF0D47A1),
                  ),
                  CartoonButtonV2(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder:
                              (context) => BelajarPage(
                                nama: widget.nama,
                                asalsekolah: asalsekolah!,
                                childId: idsiswa,
                              ),
                        ),
                      );
                    },
                    title: "Belajar Sholat",
                    icon: Icons.water_drop,
                    color1: HexColor("#f9a87b"),
                    color2: HexColor("#f97d5b"),
                    linecolor: HexColor("#f97d5b"),
                    linefontcolor: Color(0xFFF57C00),
                  ),
                  CartoonButtonV2(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder:
                              (context) => CheckInSholatPage(
                                nama: widget.nama,
                                asalsekolah: asalsekolah!,
                              ),
                        ),
                      );
                    },
                    title: "Check In Sholat",
                    icon: Icons.check_box,
                    color1: HexColor("#FFE53B"),
                    color2: HexColor("#00FFFF"),
                    linecolor: HexColor("#00FFFF"),
                    linefontcolor: Color.fromARGB(255, 13, 144, 66),
                  ),

                  CartoonButtonV2(
                    onPressed: () {
                      // Navigator.push(
                      //   context,
                      //   MaterialPageRoute(
                      //     builder: (context) => GamePilihGerakanPage(),
                      //   ),
                      // );
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder:
                              (context) => ListGamePage(
                                nama: widget.nama,
                                asalsekolah: asalsekolah!,
                                idsiswa: idsiswa!,
                              ),
                        ),
                      );
                    },
                    title: "Game Seru!",
                    icon: Icons.games_outlined,
                    color1: HexColor("#f8acff"),
                    color2: HexColor("#696eff"),
                    linecolor: HexColor("#696eff"),
                    linefontcolor: HexColor("#696eff"),
                  ),

                  // CartoonButtonV2(
                  //   onPressed: () {
                  //     Navigator.push(
                  //       context,
                  //       MaterialPageRoute(
                  //         builder: (context) => const PengaturanPage(),
                  //       ),
                  //     );
                  //   },
                  //   title: "Pengaturan",
                  //   icon: Icons.settings,
                  //   color1: HexColor("#018790"),
                  //   color2: HexColor("#00B7B5"),
                  //   linecolor: HexColor("#005461"),
                  //   linefontcolor: HexColor("#005461"),
                  // ),
                  CartoonButtonV2(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => ProfilPage()),
                      );
                    },
                    title: "Profil",
                    icon: Icons.person,
                    color1: HexColor("#6454F0"),
                    color2: HexColor("#6EE2F5"),
                    linecolor: HexColor("#6454F0"),
                    linefontcolor: Color(0xFF0D47A1),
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
