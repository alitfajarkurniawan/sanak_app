import 'dart:async';
import 'package:audioplayers/audioplayers.dart';
import 'package:firebase_storage/firebase_storage.dart';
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
import 'package:sanak_app/functions/appSettings.dart';
import 'package:sanak_app/functions/appAudio.dart';
import 'package:sizer/sizer.dart';

class GamePilihGerakanPage extends StatefulWidget {
  const GamePilihGerakanPage({
    super.key,
    required this.nama,
    required this.asalsekolah,
    required this.idsiswa,
  });
  final String nama;
  final String asalsekolah;
  final String idsiswa;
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
  final AudioPlayer _audioPlayer = AudioPlayer();

  @override
  void initState() {
    super.initState();
    AppAudio.register(_audioPlayer);
    // Support both portrait and landscape for this page
    SystemChrome.setPreferredOrientations([
      DeviceOrientation.portraitUp,
      DeviceOrientation.portraitDown,
      DeviceOrientation.landscapeLeft,
      DeviceOrientation.landscapeRight,
    ]);
    // getsoal();
  }

  // Future<void> startTickerENd() async {
  //   isMuted = !(await AppSettings.isSoundEnabled());
  //   if (isMuted) return;

  //   try {
  //     await _audioPlayer.stop();
  //     await _audioPlayer.play(AssetSource('audio/timeralend.mp3'));
  //     await _audioPlayer.setReleaseMode(ReleaseMode.loop);
  //   } catch (e) {
  //     debugPrint('Gagal memutar audio timer: $e');
  //   }
  // }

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
          // startTickerENd(); // Mulai suara detik terakhir saat mencapai 9 detik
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

  Future<void> stopAudio() async {
    try {
      await _audioPlayer.stop();
    } catch (e) {
      debugPrint('Gagal menghentikan audio: $e');
    }
  }

  @override
  void dispose() {
    // Reset to portrait-only when leaving this page
    SystemChrome.setPreferredOrientations([
      DeviceOrientation.portraitUp,
      DeviceOrientation.portraitDown,
    ]);
    _timer?.cancel();
    stopAudio();
    AppAudio.unregister(_audioPlayer);
    _audioPlayer.dispose();

    super.dispose();
  }

  Future<String?> resolveImageUrl(String url) async {
    final trimmedUrl = url.trim();
    if (trimmedUrl.isEmpty) return null;

    if (trimmedUrl.startsWith('gs://')) {
      try {
        final ref = FirebaseStorage.instance.refFromURL(trimmedUrl);
        return await ref.getDownloadURL();
      } catch (e) {
        debugPrint('Gagal resolve URL storage: $e');
        return null;
      }
    }

    return trimmedUrl;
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
              final url =
                  (item['link_gambar'] ?? item['linkGambar'] ?? '')
                      .toString()
                      .trim();
              if (url.isNotEmpty) {
                try {
                  final resolvedUrl = await resolveImageUrl(url);
                  if (resolvedUrl != null) {
                    item['resolvedLink'] = resolvedUrl;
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
        widget.idsiswa,
        widget.nama,
        scorex,
      );
      // dialogInfoAkhir(context, Icons.emoji_emotions, "", () {
      //   stopTimer();
      // }, Colors.greenAccent);
    }
  }

  Widget _buildHeader(bool isLandscape) {
    if (!startx) {
      return const SizedBox.shrink();
    }

    if (isLandscape) {
      return Container(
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
            buildCircularTimer(secondsDouble, _seconds++),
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
                          Image.asset("assets/png/star.png", height: 6.h),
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
      );
    }

    return Container(
      margin: EdgeInsets.symmetric(horizontal: 4.w, vertical: 1.h),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              CircleAvatar(
                radius: 18.sp,
                backgroundColor: Colors.deepOrange[100],
                child: Icon(
                  LineIcons.child,
                  size: 20.sp,
                  color: Colors.orangeAccent,
                ),
              ),
              SizedBox(width: 2.w),
              Card(
                color: HexColor('#7A5648'),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12.sp),
                ),
                child: Padding(
                  padding: EdgeInsets.symmetric(
                    horizontal: 8.sp,
                    vertical: 5.sp,
                  ),
                  child: Text(
                    widget.nama.toString().toUpperCase(),
                    style: GoogleFonts.baloo2(
                      textStyle: TextStyle(
                        fontSize: 13.sp,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: 1.h),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              buildCircularTimer(secondsDouble, _seconds++),
              Card(
                color: HexColor('#7A5648'),
                child: Padding(
                  padding: EdgeInsets.all(10.sp),
                  child: Row(
                    children: [
                      Image.asset("assets/png/star.png", height: 4.5.h),
                      SizedBox(width: 2.w),
                      Text(
                        scorex.toString(),
                        style: GoogleFonts.exo(
                          textStyle: TextStyle(
                            fontSize: 14.sp,
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildAnswerOption(int index, {double? width}) {
    final item = soal[currentIndex]["jawaban"][index];
    final content = InkWell(
      onTap: () async {
        if (int.parse(item['benar'].toString()) == 5) {
          stopTimer();
          setState(() {
            scorex += 5;
          });
          dialogBenarSalah(context, "benar", "Jawaban Kamu Benar!").then((_) {
            nextSoal();
          });
        } else {
          stopTimer();
          dialogBenarSalah(context, "salah", "Jawaban Kamu Salah!").then((_) {
            nextSoal();
          });
        }
      },
      child: ContainerJawabangamePilih(
        benar: int.parse(item['benar'].toString()),
        linkgambar:
            (item['resolvedLink'] ??
                    item['link_gambar'] ??
                    item['linkGambar'] ??
                    '')
                .toString()
                .trim(),
        imageBytes:
            item['imageBytes'] is Uint8List
                ? item['imageBytes'] as Uint8List
                : null,
      ),
    );

    if (width == null) {
      return content;
    }

    return SizedBox(width: width, child: content);
  }

  Widget _buildLandscapeContent() {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        _buildHeader(true),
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
                : ContainerGameSoalPilih(
                  ket: soal[currentIndex]['ket_soal'] ?? 'Loading...',
                ),
          ],
        ),
        soal.isEmpty
            ? Container()
            : Row(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                _buildAnswerOption(0),
                Gap(10.w),
                _buildAnswerOption(1),
                Gap(10.w),
                _buildAnswerOption(2),
              ],
            ),
      ],
    );
  }

  Widget _buildPortraitContent() {
    return SingleChildScrollView(
      child: Padding(
        padding: EdgeInsets.symmetric(vertical: 2.h, horizontal: 4.w),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            _buildHeader(false),
            SizedBox(height: 2.h),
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
                : ContainerGameSoalPilih(
                  ket: soal[currentIndex]['ket_soal'] ?? 'Loading...',
                ),
            SizedBox(height: 2.h),
            if (soal.isNotEmpty)
              Wrap(
                alignment: WrapAlignment.center,
                spacing: 4.w,
                runSpacing: 2.h,
                children: [
                  _buildAnswerOption(0, width: 28.w),
                  _buildAnswerOption(1, width: 28.w),
                  _buildAnswerOption(2, width: 28.w),
                ],
              ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return OrientationBuilder(
      builder: (context, orientation) {
        final isLandscape = orientation == Orientation.landscape;

        return Scaffold(
          body: Container(
            decoration: BoxDecoration(
              image: DecorationImage(
                image: AssetImage("assets/png/bggame1.png"),
                fit: BoxFit.cover,
              ),
            ),
            child: SafeArea(
              child:
                  isLandscape
                      ? _buildLandscapeContent()
                      : _buildPortraitContent(),
            ),
          ),
        );
      },
    );
  }
}
