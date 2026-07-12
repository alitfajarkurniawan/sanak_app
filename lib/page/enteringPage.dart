import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:sanak_app/functions/addUserAnak.dart';
import 'package:sanak_app/page/berandaPageV2.dart';
import 'package:sanak_app/page/pilihKarakterPage.dart';
import 'package:sanak_app/widgets/dialogPilihSekolah.dart';
import 'package:sanak_app/widgets/inputFIeldV1.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:sizer/sizer.dart';

class Enteringpage extends StatefulWidget {
  const Enteringpage({super.key});

  @override
  State<Enteringpage> createState() => _EnteringpageState();
}

class _EnteringpageState extends State<Enteringpage> {
  final TextEditingController ctrname = TextEditingController();
  final TextEditingController ctrumur = TextEditingController(text: '6');
  final TextEditingController ctrsekolah = TextEditingController();
  bool logedin = false;
  int umur = 6;
  String iddoc = '';
  // Status untuk menyembunyikan tombol landing page saat dialog profil terbuka.
  bool _isProfilDialogOpen = false;

  @override
  void initState() {
    super.initState();

    SystemChrome.setPreferredOrientations([
      DeviceOrientation.portraitUp,
      DeviceOrientation.portraitDown,
    ]);
    getPref();
  }

  @override
  void dispose() {
    ctrname.dispose();
    ctrumur.dispose();
    ctrsekolah.dispose();

    SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);

    super.dispose();
  }

  void getPref() async {
    // loading();
    final prefs = await SharedPreferences.getInstance();
    final String? xname = prefs.getString('nama');

    setState(() {
      // uid = xuid.toString();
      // ctrname.text = xname.toString();
      if (xname.toString() == 'null') {
        logedin = false;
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

  Future<void> _showDialogProfil() async {
    setState(() {
      _isProfilDialogOpen = true;
    });

    final bool? shouldContinue = await showDialog<bool>(
      context: context,
      barrierDismissible: false,
      builder: (dialogContext) {
        return Dialog(
          backgroundColor: Colors.transparent,
          insetPadding: EdgeInsets.symmetric(horizontal: 5.w, vertical: 4.h),
          child: Container(
            constraints: const BoxConstraints(maxWidth: 480),
            decoration: BoxDecoration(
              color: const Color(0xFFFFFCF5),
              borderRadius: BorderRadius.circular(28),
              boxShadow: const [
                BoxShadow(
                  color: Color(0x55000000),
                  blurRadius: 22,
                  offset: Offset(0, 10),
                ),
              ],
            ),
            child: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    width: double.infinity,
                    padding: EdgeInsets.symmetric(
                      horizontal: 6.w,
                      vertical: 2.8.h,
                    ),
                    decoration: const BoxDecoration(
                      gradient: LinearGradient(
                        colors: [Color(0xFF1F6B3F), Color(0xFF368D52)],
                      ),
                      borderRadius: BorderRadius.vertical(
                        top: Radius.circular(28),
                      ),
                    ),
                    child: Column(
                      children: [
                        Container(
                          width: 15.w,
                          height: 15.w,
                          decoration: BoxDecoration(
                            color: const Color(0xFFFFD15A),
                            shape: BoxShape.circle,
                            border: Border.all(color: Colors.white, width: 2.5),
                          ),
                          child: Icon(
                            Icons.waving_hand_rounded,
                            color: const Color(0xFF1F6B3F),
                            size: 30.sp,
                          ),
                        ),
                        SizedBox(height: 1.2.h),
                        Text(
                          'Mari Berkenalan!',
                          textAlign: TextAlign.center,
                          style: GoogleFonts.baloo2(
                            fontSize: 22.sp,
                            fontWeight: FontWeight.w800,
                            color: Colors.white,
                          ),
                        ),
                        SizedBox(height: 0.4.h),
                        Text(
                          'Isi data singkat sebelum memulai petualangan SANAK.',
                          textAlign: TextAlign.center,
                          style: GoogleFonts.nunito(
                            fontSize: 12.sp,
                            fontWeight: FontWeight.w600,
                            color: Colors.white.withOpacity(0.88),
                          ),
                        ),
                      ],
                    ),
                  ),

                  Padding(
                    padding: EdgeInsets.fromLTRB(6.w, 2.6.h, 6.w, 3.h),
                    child: Column(
                      children: [
                        buildInputField(
                          controller: ctrname,
                          hintText: 'Nama Lengkap kamu siapa?',
                          icon: Icons.person_rounded,
                        ),

                        SizedBox(height: 1.7.h),

                        buildInputField(
                          controller: ctrsekolah,
                          hintText: 'Kamu sekolah di mana?',
                          icon: Icons.school_rounded,
                          readOnly: true,
                          onTap: () {
                            dialogPilihSekolah(context, ctrsekolah);
                          },
                        ),

                        SizedBox(height: 1.7.h),

                        Row(
                          children: [
                            Expanded(
                              child: buildInputField(
                                controller: ctrumur,
                                hintText: 'Usia',
                                icon: Icons.cake_rounded,
                                readOnly: true,
                              ),
                            ),

                            SizedBox(width: 2.w),

                            _buildAgeButton(
                              icon: Icons.remove_rounded,
                              color: const Color(0xFFE85C4B),
                              onTap: () {
                                if (umur > 6) {
                                  setState(() {
                                    umur--;
                                    ctrumur.text = umur.toString();
                                  });
                                }
                              },
                            ),

                            SizedBox(width: 1.5.w),

                            _buildAgeButton(
                              icon: Icons.add_rounded,
                              color: const Color(0xFF2E8B57),
                              onTap: () {
                                if (umur < 8) {
                                  setState(() {
                                    umur++;
                                    ctrumur.text = umur.toString();
                                  });
                                }
                              },
                            ),
                          ],
                        ),

                        SizedBox(height: 0.8.h),

                        Text(
                          'Usia belajar SANAK: 6 sampai 8 tahun',
                          style: GoogleFonts.nunito(
                            fontSize: 13.sp,
                            color: const Color(0xFF6D756E),
                            fontWeight: FontWeight.w600,
                          ),
                        ),

                        SizedBox(height: 2.5.h),

                        SizedBox(
                          width: double.infinity,
                          height: 7.h,
                          child: _buildPrimaryButton(
                            text: 'Mulai Petualangan',
                            icon: Icons.play_arrow_rounded,
                            onTap: () {
                              if (ctrname.text.trim().isEmpty) {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  const SnackBar(
                                    content: Text(
                                      'Yuk isi nama terlebih dahulu.',
                                    ),
                                  ),
                                );
                                return;
                              }

                              if (ctrsekolah.text.trim().isEmpty) {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  const SnackBar(
                                    content: Text(
                                      'Pilih sekolah terlebih dahulu.',
                                    ),
                                  ),
                                );
                                return;
                              }
                              addUserAnak(
                                ctrname.text.trim(),
                                ctrumur.text.trim(),
                                ctrsekolah.text.trim(),
                                "urlavatar",
                                "gender",
                                "idOrtu",
                                context,
                              ).then((value) {
                                // Handle the returned value if needed

                                if (value.isNotEmpty) {
                                  setState(() {
                                    iddoc = value;
                                    Navigator.of(dialogContext).pop(true);
                                  });
                                } else {
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    const SnackBar(
                                      content: Text(
                                        'Gagal menyimpan data. Silakan coba lagi.',
                                      ),
                                    ),
                                  );
                                }
                              });
                            },
                          ),
                        ),

                        SizedBox(height: 1.h),

                        TextButton(
                          onPressed: () {
                            Navigator.of(dialogContext).pop(false);
                          },
                          child: Text(
                            'Nanti saja',
                            style: GoogleFonts.nunito(
                              fontSize: 13.sp,
                              color: const Color(0xFF667168),
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );

    if (!mounted) return;

    setState(() {
      _isProfilDialogOpen = false;
    });

    if (shouldContinue == true && iddoc.isNotEmpty) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (context) => BerandaPageV2(nama: ctrname.text.trim()),
        ),
      );
    }
  }

  Widget _buildAgeButton({
    required IconData icon,
    required Color color,
    required VoidCallback onTap,
  }) {
    return Material(
      color: color,
      borderRadius: BorderRadius.circular(16),
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: onTap,
        child: SizedBox(
          width: 12.w,
          height: 7.h,
          child: Icon(icon, color: Colors.white, size: 22.sp),
        ),
      ),
    );
  }

  Widget _buildPrimaryButton({
    required String text,
    required IconData icon,
    required VoidCallback onTap,
  }) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        borderRadius: BorderRadius.circular(18),
        onTap: onTap,
        child: Ink(
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              colors: [Color(0xFFFFD252), Color(0xFFFFB900)],
            ),
            borderRadius: BorderRadius.circular(18),
            border: Border.all(color: const Color(0xFF2B2514), width: 2),
            boxShadow: const [
              // BoxShadow(
              //   color: Color(0x55000000),
              //   blurRadius: 8,
              //   offset: Offset(0, 5),
              // ),
            ],
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icon, color: const Color(0xFF1C1C1C), size: 25.sp),
              SizedBox(width: 1.6.w),
              Text(
                text,
                style: GoogleFonts.nunito(
                  fontSize: 15.5.sp,
                  fontWeight: FontWeight.w900,
                  color: const Color(0xFF1C1C1C),
                ),
              ),
            ],
          ),
        ),
      ),
    );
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

                  AnimatedSwitcher(
                    duration: const Duration(milliseconds: 220),
                    transitionBuilder: (child, animation) {
                      return FadeTransition(
                        opacity: animation,
                        child: ScaleTransition(scale: animation, child: child),
                      );
                    },
                    child:
                        _isProfilDialogOpen
                            ? const SizedBox(
                              key: ValueKey('hidden_start_button'),
                            )
                            : Column(
                              key: const ValueKey('visible_start_button'),
                              children: [
                                SizedBox(height: 1.9.h),

                                SizedBox(
                                  width: 74.w,
                                  height: 8.h,
                                  child: _buildPrimaryButton(
                                    text: 'Ayo, Mulai Belajar!',
                                    icon: Icons.play_arrow_rounded,
                                    onTap: _showDialogProfil,
                                  ),
                                ),

                                SizedBox(height: 1.5.h),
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
