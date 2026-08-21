import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';
import 'package:sanak_app/page/cekLoginPage.dart';
import 'package:sizer/sizer.dart';

class SplashPage extends StatefulWidget {
  const SplashPage({super.key});

  @override
  State<SplashPage> createState() => _SplashPageState();
}

class _SplashPageState extends State<SplashPage> {
  @override
  void initState() {
    super.initState();
    Future.delayed(const Duration(seconds: 3), () {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const CekLoginPage()),
      );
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
                  Color(0x90000000),
                  Colors.transparent,
                  Color(0x99000000),
                ],
                stops: [0.0, 0.5, 1.0],
              ),
            ),
          ),
          SafeArea(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 6.w, vertical: 2.h),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  const Spacer(),
                  RichText(
                    textAlign: TextAlign.center,
                    text: TextSpan(
                      children: [
                        TextSpan(
                          text: 'SA',
                          style: GoogleFonts.baloo2(
                            fontSize: 40.sp,
                            fontWeight: FontWeight.w900,
                            color: const Color(0xFF2D8247),
                            shadows: const [
                              Shadow(
                                color: Color(0x66000000),
                                blurRadius: 6,
                                offset: Offset(0, 3),
                              ),
                            ],
                          ),
                        ),
                        TextSpan(
                          text: 'NA',
                          style: GoogleFonts.baloo2(
                            fontSize: 40.sp,
                            fontWeight: FontWeight.w900,
                            color: const Color(0xFFFFCF3E),
                            shadows: const [
                              Shadow(
                                color: Color(0x66000000),
                                blurRadius: 6,
                                offset: Offset(0, 3),
                              ),
                            ],
                          ),
                        ),
                        TextSpan(
                          text: 'K',
                          style: GoogleFonts.baloo2(
                            fontSize: 40.sp,
                            fontWeight: FontWeight.w900,
                            color: const Color(0xFFFF5A8B),
                            shadows: const [
                              Shadow(
                                color: Color(0x66000000),
                                blurRadius: 6,
                                offset: Offset(0, 3),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: 1.h),
                  Text(
                    'Belajar Sholat Anak sambil bermain',
                    textAlign: TextAlign.center,
                    style: GoogleFonts.nunito(
                      fontSize: 15.sp,
                      fontWeight: FontWeight.w700,
                      color: Colors.white,
                      shadows: const [
                        Shadow(color: Color(0x77000000), blurRadius: 5),
                      ],
                    ),
                  ),
                  const Spacer(),
                  LoadingAnimationWidget.staggeredDotsWave(
                    color: const Color(0xFFFFCF3E),
                    size: 40.sp,
                  ),
                  SizedBox(height: 1.5.h),
                  Text(
                    'Sedang mempersiapkan aplikasi...',
                    textAlign: TextAlign.center,
                    style: GoogleFonts.nunito(
                      fontSize: 12.sp,
                      color: Colors.white70,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const Spacer(),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
