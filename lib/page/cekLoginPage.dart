import 'dart:io';

import 'package:device_info_plus/device_info_plus.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';
import 'package:sanak_app/page/berandaPageV2.dart';
import 'package:sanak_app/page/enteringPage.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:sizer/sizer.dart';

class CekLoginPage extends StatefulWidget {
  const CekLoginPage({super.key});

  @override
  State<CekLoginPage> createState() => _CekLoginPageState();
}

class _CekLoginPageState extends State<CekLoginPage> {
  bool logedin = false;

  @override
  void initState() {
    super.initState();

    SystemChrome.setPreferredOrientations([
      DeviceOrientation.portraitUp,
      DeviceOrientation.portraitDown,
    ]);
    getPref();
    // checkAndroidApi();
  }

  @override
  void dispose() {
    SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);

    super.dispose();
  }

  // void checkAndroidApi() async {
  //   if (Platform.isAndroid) {
  //     DeviceInfoPlugin deviceInfo = DeviceInfoPlugin();
  //     AndroidDeviceInfo androidInfo = await deviceInfo.androidInfo;

  //     int apiLevel = androidInfo.version.sdkInt; // e.g., 34, 35, 36
  //     print('Android API Level: $apiLevel');
  //   }
  // }

  void getPref() async {
    // loading();
    final prefs = await SharedPreferences.getInstance();
    final String? xname = prefs.getString('nama');

    setState(() {
      // uid = xuid.toString();
      // ctrname.text = xname.toString();
      if (xname.toString() == 'null') {
        logedin = false;
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => Enteringpage()),
        );
      } else {
        logedin = true;
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(
            builder: (context) => BerandaPageV2(nama: xname.toString()),
          ),
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        fit: StackFit.expand,
        children: [
          Image.asset('assets/png/back1.png', fit: BoxFit.cover),

          const DecoratedBox(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  Color(0x12000000),
                  Colors.transparent,
                  Color(0x7A103D22),
                ],
                stops: [0.0, 0.48, 1.0],
              ),
            ),
          ),

          SafeArea(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 6.w, vertical: 2.h),
              child: Column(
                children: [
                  SizedBox(height: 2.h),

                  RichText(
                    text: TextSpan(
                      children: [
                        TextSpan(
                          text: 'SA',
                          style: GoogleFonts.baloo2(
                            fontSize: 39.sp,
                            fontWeight: FontWeight.w900,
                            color: const Color(0xFF2D8247),
                            shadows: const [
                              Shadow(
                                color: Color(0x44000000),
                                blurRadius: 5,
                                offset: Offset(0, 3),
                              ),
                            ],
                          ),
                        ),
                        TextSpan(
                          text: 'NA',
                          style: GoogleFonts.baloo2(
                            fontSize: 39.sp,
                            fontWeight: FontWeight.w900,
                            color: const Color(0xFFFFCF3E),
                            shadows: const [
                              Shadow(
                                color: Color(0x44000000),
                                blurRadius: 5,
                                offset: Offset(0, 3),
                              ),
                            ],
                          ),
                        ),
                        TextSpan(
                          text: 'K',
                          style: GoogleFonts.baloo2(
                            fontSize: 39.sp,
                            fontWeight: FontWeight.w900,
                            color: const Color(0xFFFF5A8B),
                            shadows: const [
                              Shadow(
                                color: Color(0x44000000),
                                blurRadius: 5,
                                offset: Offset(0, 3),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),

                  SizedBox(height: 0.8.h),

                  Container(
                    padding: EdgeInsets.symmetric(
                      horizontal: 5.w,
                      vertical: 1.25.h,
                    ),
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(
                        colors: [Color(0xFF1E6B3C), Color(0xFF31894E)],
                      ),
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(
                        color: Colors.white.withOpacity(0.35),
                        width: 1.2,
                      ),
                      boxShadow: const [
                        BoxShadow(
                          color: Color(0x44000000),
                          blurRadius: 10,
                          offset: Offset(0, 5),
                        ),
                      ],
                    ),
                    child: Text(
                      'Aplikasi Belajar Sholat Anak',
                      textAlign: TextAlign.center,
                      style: GoogleFonts.baloo2(
                        fontSize: 17.sp,
                        color: Colors.white,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ),
                  const Spacer(),
                  Center(
                    child: Container(
                      child: Column(
                        children: [
                          LoadingAnimationWidget.bouncingBall(
                            color: Colors.amber,
                            size: 40.sp,
                          ),
                          SizedBox(height: 1.h),
                          Container(
                            padding: EdgeInsets.symmetric(
                              horizontal: 5.w,
                              vertical: 1.25.h,
                            ),
                            decoration: BoxDecoration(
                              color: Colors.amber[800],
                              // gradient: const LinearGradient(
                              //   colors: [Color(0xFF1E6B3C), Color(0xFF31894E)],
                              // ),
                              borderRadius: BorderRadius.circular(20),
                              border: Border.all(
                                color: Colors.white30,
                                width: 1.2,
                              ),
                              boxShadow: const [
                                BoxShadow(
                                  color: Color(0x44000000),
                                  blurRadius: 10,
                                  offset: Offset(0, 5),
                                ),
                              ],
                            ),
                            child: Text(
                              'Cek Data Dulu...!',
                              textAlign: TextAlign.center,
                              style: GoogleFonts.baloo2(
                                fontSize: 15.sp,
                                color: Colors.white,
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),

                  const Spacer(),

                  Text(
                    'Belajar sholat sambil bermain bersama SANAK',
                    textAlign: TextAlign.center,
                    style: GoogleFonts.nunito(
                      fontSize: 14.sp,
                      color: Colors.white,
                      fontWeight: FontWeight.w800,
                      shadows: const [
                        Shadow(color: Color(0x99000000), blurRadius: 5),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
