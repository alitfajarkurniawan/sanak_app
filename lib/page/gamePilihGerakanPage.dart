import 'dart:async';
import 'dart:typed_data';
import 'package:flame_audio/flame_audio.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:gap/gap.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:hexcolor/hexcolor.dart';
import 'package:line_icons/line_icons.dart';
import 'package:sanak_app/functions/getSoalTebakGambar.dart';
import 'package:sanak_app/widgets/containerGamePilih.dart';
import 'package:sanak_app/widgets/containerJawabanGamePilih.dart';
import 'package:sanak_app/widgets/dialogBenarSalah.dart';
import 'package:sanak_app/widgets/dialogInfoAkhir.dart';
import 'package:sanak_app/widgets/dialogLoading.dart';
import 'package:sanak_app/widgets/timerGame.dart';
import 'package:sizer/sizer.dart';

class GamePilihGerakanPage extends StatefulWidget {
  const GamePilihGerakanPage({
    super.key,
    required this.nama,
    required this.asalsekolah,
  });
  final String nama;
  final String asalsekolah;
  @override
  State<GamePilihGerakanPage> createState() => _GamePilihGerakanPageState();
}

class _GamePilihGerakanPageState extends State<GamePilihGerakanPage> {
  List soal = [];
  int currentIndex = 0;
  Timer? _timer;
  int _seconds = 0;
  int maxtimer = 10;
  double secondsDouble = 0.0;
  double maxtimerdoble = 0.10;
  int scorex = 0;

  bool isMuted = false;
  bool startx = false;
  @override
  void initState() {
    super.initState();
    // Force landscape mode when entering this page
    SystemChrome.setPreferredOrientations([
      DeviceOrientation.landscapeLeft,
      DeviceOrientation.landscapeRight,
    ]);
    // getsoal();
  }

  Future<void> startTickerENd() async {
    // Inisialisasi BGM
    // FlameAudio.initialize();

    // Preload audio agar tidak ada delay saat diputar
    await FlameAudio.audioCache.load('timeralend.mp3');

    // Putar musik secara looping
    if (!isMuted) {
      FlameAudio.play('timeralend.mp3', volume: 100);
    }
  }

  // Future<void> stopTickerEnd() async {
  //   // Inisialisasi BGM
  //   // FlameAudio.bgm.initialize();
  //   // Putar musik secara looping
  //   if (!isMuted) {
  //     FlameAudio.stop();
  //   }
  // }

  void startTimer() {
    _timer?.cancel();
    _seconds = 0;
    _timer = Timer.periodic(Duration(seconds: 1), (timer) {
      setState(() {
        _seconds + 1;
        secondsDouble =
            _seconds / 10; // Assuming 20 seconds total for full progress
        if (_seconds == 6) {
          startTickerENd(); // Mulai suara detik terakhir saat mencapai 9 detik
        } else if (_seconds >= 10) {
          // FlameAudio.stop(); // Hentikan suara detik terakhir saat waktu habis
          timer.cancel();
          dialogBenarSalah(context, "salah", "Kamu kehabisan waktu!").then((
            value,
          ) {
            nextSoal();
            // startTimer();
          });
        }
        // if (_seconds >= 10) {
        //   stopTimer();
        //   dialogBenarSalah(context, "salah", "Kamu kehabisan waktu!").then((
        //     value,
        //   ) {
        //     nextSoal();
        //     startTimer();
        //   });
        // }
      });
    });
  }

  void stopTimer() => _timer?.cancel();

  @override
  void dispose() {
    // Reset to your default app orientation when leaving this page
    SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);
    _timer?.cancel(); // Crucial: Prevent memory leaks

    super.dispose();
  }

  Future<Uint8List?> downloadImageBytes(String url) async {
    try {
      final byteData = await NetworkAssetBundle(Uri.parse(url)).load(url);
      return byteData.buffer.asUint8List();
    } catch (e) {
      debugPrint('Gagal unduh gambar: $e');
      return null;
    }
  }

  void getsoal() async {
    if (!mounted) return;
    dialogLoading(context); // Tampilkan dialog loading

    try {
      List soalx = await getSoalTebakGambar();

      // Process semua soal + gambar secara parallel

      final loaded = await Future.wait(
        soalx.map((doc) async {
          final data = Map<String, dynamic>.from(
            doc.data() as Map<String, dynamic>,
          );
          final jawaban = List<Map<String, dynamic>>.from(
            data['jawaban'] ?? [],
          );

          // Download SEMUA gambar dalam soal ini secara parallel (bukan sequential)
          await Future.wait(
            jawaban.map((item) async {
              final url = item['link_gambar']?.toString() ?? '';
              if (url.isNotEmpty) {
                try {
                  final bytes = await downloadImageBytes(url);
                  if (bytes != null) {
                    item['imageBytes'] = bytes;
                  }
                } catch (e) {
                  debugPrint('Error downloading image: $e');
                }
              }
            }),
            eagerError: false, // Lanjutkan walau ada error
          );

          data['jawaban'] = jawaban;
          return data;
        }),
      );

      loaded.shuffle();

      if (mounted) {
        setState(() {
          soal = loaded;
          startx = true;
        });
        Navigator.of(context).pop();
        startTimer();
      }
    } catch (e) {
      debugPrint('Error getsoal: $e');
      if (mounted) Navigator.of(context).pop();
    }
  }
  // void getsoal() async {
  //   List soalx = await getSoalTebakGambar();
  //   dialogLoading(
  //     context,
  //   ); // Tampilkan dialog loading saat mulai mengambil soal
  //   final loaded = await Future.wait(
  //     soalx.map((doc) async {
  //       final data = Map<String, dynamic>.from(
  //         doc.data() as Map<String, dynamic>,
  //       );
  //       final jawaban = List<Map<String, dynamic>>.from(data['jawaban'] ?? []);

  //       for (var i = 0; i < jawaban.length; i++) {
  //         final url = jawaban[i]['link_gambar']?.toString() ?? '';
  //         if (url.isNotEmpty) {
  //           final bytes = await downloadImageBytes(url);
  //           if (bytes != null) {
  //             jawaban[i]['imageBytes'] = bytes;
  //           }
  //         }
  //       }

  //       data['jawaban'] = jawaban;
  //       return data;
  //     }),
  //   );

  //   loaded.shuffle(); // randomize the order

  //   if (mounted) {
  //     setState(() {
  //       soal = loaded;
  //     });
  //   }
  //   Navigator.of(context).pop(); // Tutup dialog loading setelah soal siap
  //   startTimer(); // Mulai timer setelah soal siap
  // }

  void nextSoal() {
    if (currentIndex < soal.length - 1) {
      setState(() {
        currentIndex++;
        startTimer();
      });
    } else {
      // Aksi ketika soal sudah selesai semua
      // ScaffoldMessenger.of(context).showSnackBar(
      //   const SnackBar(content: Text('Semua soal telah selesai dikerjakan!')),
      // );

      stopTimer();
      dialogInfoAkhir(
        context,
        () {
          stopTimer();
        },
        widget.asalsekolah,
        "idSiswa",
        widget.nama,
        scorex,
      );
      // dialogInfoAkhir(context, Icons.emoji_emotions, "", () {
      //   stopTimer();
      // }, Colors.greenAccent);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          image: DecorationImage(
            image: AssetImage("assets/png/bggame1.png"),
            fit: BoxFit.cover,
          ),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Visibility(
              visible: startx,
              child: Container(
                margin: EdgeInsets.only(left: 6.h),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        CircleAvatar(
                          radius: 20.sp,
                          backgroundColor: Colors.deepOrange[100],
                          child: Icon(
                            LineIcons.child,
                            size: 25.sp,
                            color: Colors.orangeAccent,
                          ),
                        ),
                        Card(
                          color: HexColor('#7A5648'),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(15.sp),
                          ),
                          child: Container(
                            padding: EdgeInsets.symmetric(
                              horizontal: 10.sp,
                              vertical: 5.sp,
                            ),
                            child: Column(
                              children: [
                                Container(
                                  padding: EdgeInsets.all(7.sp),
                                  child: Text(
                                    widget.nama.toString().toUpperCase(),
                                    style: GoogleFonts.baloo2(
                                      textStyle: TextStyle(
                                        fontSize: 15.sp,
                                        color: Colors.white,
                                        // fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                    buildCircularTimer(
                      secondsDouble,
                      _seconds++,
                    ), // Contoh penggunaan widget timer
                    Container(
                      margin: EdgeInsets.only(right: 15.h),

                      child: Card(
                        color: HexColor('#7A5648'),
                        child: Container(
                          padding: EdgeInsets.all(10.sp),
                          child: Row(
                            children: [
                              Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  // Icon(
                                  //   Icons.star,
                                  //   color: Colors.yellowAccent,
                                  //   size: 22.sp,
                                  // ),
                                  Image.asset(
                                    "assets/png/star.png",
                                    // width: 1.w,
                                    height: 6.h,
                                  ),
                                  Gap(10.sp),
                                  Text(
                                    scorex.toString(),
                                    style: GoogleFonts.exo(
                                      textStyle: TextStyle(
                                        fontSize: 16.sp,
                                        color: Colors.white,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                soal.isEmpty
                    ? Visibility(
                      visible: startx == false ? true : false,
                      child: IconButton(
                        onPressed: () => getsoal(),
                        icon: Image.asset(
                          height: 60.sp,
                          "assets/png/mulaibermain.png",
                        ),
                      ),
                    )
                    //  ElevatedButton(
                    //   onPressed: () => getsoal(),
                    //   // onPressed: () => startTimer(),
                    //   child: Text('Mulai'),
                    // )
                    : ContainerGameSoalPilih(
                      ket: soal[currentIndex]['ket_soal'] ?? 'Loading...',
                    ),
              ],
            ),
            // ElevatedButton(
            //   onPressed: () {
            //     setState(() {});
            //   },
            //   child: const Text('Next Soal'),
            // ),
            soal.isEmpty
                ? Container()
                : Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    InkWell(
                      onTap: () async {
                        if (int.parse(
                              soal[currentIndex]["jawaban"][0]['benar']
                                  .toString(),
                            ) ==
                            5) {
                          stopTimer(); // Hentikan timer saat jawaban benar
                          setState(() {
                            scorex += 5; // Tambahkan skor jika benar
                          });
                          dialogBenarSalah(
                            context,
                            "benar",
                            "Jawaban Kamu Benar!",
                          ).then((value) {
                            nextSoal();
                            // startTimer();
                            // Hentikan timer saat berpindah ke soal berikutnya
                          });
                        } else {
                          stopTimer();
                          dialogBenarSalah(
                            context,
                            "salah",
                            "Jawaban Kamu Salah!",
                          ).then((value) {
                            nextSoal();
                            // startTimer();
                          });
                          // print(a);
                        }
                      },
                      child: ContainerJawabangamePilih(
                        benar: int.parse(
                          soal[currentIndex]["jawaban"][0]['benar'].toString(),
                        ),
                        linkgambar:
                            soal[currentIndex]["jawaban"][0]['link_gambar']
                                .toString(),
                        imageBytes:
                            soal[currentIndex]["jawaban"][0]['imageBytes']
                                as Uint8List?,
                      ),
                    ),
                    Gap(10.w),
                    InkWell(
                      child: ContainerJawabangamePilih(
                        benar: int.parse(
                          soal[currentIndex]["jawaban"][1]['benar'].toString(),
                        ),
                        linkgambar:
                            soal[currentIndex]["jawaban"][1]['link_gambar']
                                .toString(),
                        imageBytes:
                            soal[currentIndex]["jawaban"][1]['imageBytes']
                                as Uint8List?,
                      ),
                      onTap: () async {
                        // Logika ketika jawaban dipilih
                        if (int.parse(
                              soal[currentIndex]["jawaban"][1]['benar']
                                  .toString(),
                            ) ==
                            5) {
                          stopTimer(); // Hentikan timer saat jawaban benar
                          setState(() {
                            scorex += 5; // Tambahkan skor jika benar
                          });
                          dialogBenarSalah(
                            context,
                            "benar",
                            "Jawaban Kamu Benar!",
                          ).then((value) {
                            nextSoal();
                            // startTimer();
                          });
                        } else {
                          stopTimer();
                          dialogBenarSalah(
                            context,
                            "salah",
                            "Jawaban Kamu Salah!",
                          ).then((value) {
                            nextSoal();
                            // startTimer();
                          });
                          // print(a);
                        }
                      },
                    ),
                    Gap(10.w),
                    InkWell(
                      child: ContainerJawabangamePilih(
                        benar: int.parse(
                          soal[currentIndex]["jawaban"][2]['benar'].toString(),
                        ),
                        linkgambar:
                            soal[currentIndex]["jawaban"][2]['link_gambar']
                                .toString(),
                        imageBytes:
                            soal[currentIndex]["jawaban"][2]['imageBytes']
                                as Uint8List?,
                      ),
                      onTap: () async {
                        // Logika ketika jawaban dipilih
                        if (int.parse(
                              soal[currentIndex]["jawaban"][2]['benar']
                                  .toString(),
                            ) ==
                            5) {
                          stopTimer();
                          setState(() {
                            scorex += 5; // Tambahkan skor jika benar
                          });
                          dialogBenarSalah(
                            context,
                            "benar",
                            "Jawaban Kamu Benar!",
                          ).then((value) {
                            nextSoal();
                            // startTimer();
                          });
                        } else {
                          stopTimer();
                          dialogBenarSalah(
                            context,
                            "salah",
                            "Jawaban Kamu Salah!",
                          ).then((value) {
                            nextSoal();
                            // startTimer();
                          });
                          // print(a);
                        }
                      },
                    ),
                  ],
                ),
          ],
        ),
      ),
    );
  }
}
