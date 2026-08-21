import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:gap/gap.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:hexcolor/hexcolor.dart';
import 'package:iconsax_plus/iconsax_plus.dart';
import 'package:line_icons/line_icons.dart';
import 'package:ndialog/ndialog.dart';
import 'package:sanak_app/page/listGamePage.dart';
import 'package:sizer/sizer.dart';

class GamePuzzleRukunPagev2 extends StatefulWidget {
  const GamePuzzleRukunPagev2({
    super.key,
    required this.nama,
    required this.asalsekolah,
    required this.idsiswa,
  });
  final String nama;
  final String asalsekolah;
  final String idsiswa;

  @override
  State<GamePuzzleRukunPagev2> createState() => _GamePuzzleRukunPagev2State();
}

class _GamePuzzleRukunPagev2State extends State<GamePuzzleRukunPagev2> {
  // List untuk menyimpan pilihan rukun yang diacak
  List<DocumentSnapshot> _shuffledOptions = [];
  // Map untuk memantau slot target mana saja yang sudah berhasil terisi
  Map<int, Map<String, dynamic>?> _slots = {};
  bool _isInitialized = false;
  int limit = 3;
  int scorex = 0;
  int nyawa = 3;
  int level = 1;
  bool _scoreSudahDisimpan = false;
  bool _hasShownCompletionDialog = false;

  Future<void> _simpanScorePuzzle({
    required bool berhasil,
    required int levelTersimpan,
  }) async {
    if (_scoreSudahDisimpan) return;

    setState(() {
      _scoreSudahDisimpan = true;
    });

    await FirebaseFirestore.instance.collection('score_puzzles').add({
      'nama': widget.nama,
      'asal_sekolah': widget.asalsekolah,
      'nilai_score': scorex,
      'level_terakhir_berhasil_selesai': levelTersimpan,
      'jumlah_nyawa_kesempatan_saat_selesai': nyawa,
      'status': berhasil ? 'berhasil menyelesaikan' : 'belum berhasil',
      'terakhir_update': FieldValue.serverTimestamp(),
      'idsiswa': widget.idsiswa,
    });
  }

  // Fungsi untuk menginisialisasi game setelah data Firestore berhasil dimuat
  void _initializeGame(List<DocumentSnapshot> docs) {
    // Pastikan game diinisialisasi ulang saat jumlah dokumen berubah,
    // misalnya setelah limit bertambah dari 3 ke 6.
    if (!_isInitialized || _slots.length != docs.length) {
      _shuffledOptions = List.from(docs)..shuffle();
      _slots = {
        for (var doc in docs)
          (doc.data() as Map<String, dynamic>)['id'] as int: null,
      };
      _isInitialized = true;
    }
  }

  void _resetGame(bool menang) {
    if (menang == true) {
      setState(() {
        limit = limit + 2;
        _isInitialized = false;
        _shuffledOptions = [];
        _slots = {};
        scorex = scorex + 5;
      });
    } else {
      setState(() {
        limit = 3;
        _isInitialized = false;
        _shuffledOptions = [];
        _slots = {};
      });
    }
  }

  Future<void> _showGameCompletedDialog() async {
    if (_hasShownCompletionDialog || !mounted) return;
    _hasShownCompletionDialog = true;

    await Dialog(
      backgroundColor: Colors.white,
      child: Container(
        padding: EdgeInsets.all(16.sp),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              Icons.emoji_events_outlined,
              size: 38.sp,
              color: Colors.deepOrange,
            ),
            Gap(12.sp),
            Text(
              'Selamat! Game berhasil ditamatkan',
              textAlign: TextAlign.center,
              style: GoogleFonts.ubuntu(
                textStyle: TextStyle(
                  fontSize: 16.sp,
                  color: Colors.black,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            Gap(10.sp),
            Text(
              'Score: $scorex\nLevel: $level\nSisa nyawa: $nyawa',
              textAlign: TextAlign.center,
              style: GoogleFonts.ubuntu(
                textStyle: TextStyle(fontSize: 15.sp, color: Colors.black87),
              ),
            ),
            Gap(18.sp),
            ElevatedButton(
              onPressed: () async {
                await _simpanScorePuzzle(berhasil: true, levelTersimpan: level);
                if (!mounted) return;
                Navigator.pop(context);
                await Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(
                    builder:
                        (context) => ListGamePage(
                          nama: widget.nama,
                          asalsekolah: widget.asalsekolah,
                          idsiswa: widget.idsiswa,
                        ),
                  ),
                );
              },
              child: Text(
                'Simpan Score',
                style: GoogleFonts.ubuntu(
                  textStyle: TextStyle(
                    fontSize: 14.sp,
                    color: Colors.black,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    ).show(context);
  }

  Future<void> kurangNyawa() async {
    setState(() {
      nyawa = nyawa - 1;
    });

    if (nyawa == 0) {
      await _simpanScorePuzzle(
        berhasil: false,
        levelTersimpan: level > 1 ? level - 1 : 0,
      );

      if (!mounted) return;

      Dialog(
        backgroundColor: Colors.white,
        child: Container(
          height: 28.h,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Icon(
                Icons.warning_rounded,
                size: 30.sp,
                color: Colors.deepOrange,
              ),
              Gap(10.sp),
              Text(
                "Kesempatan Mu Habis, AYo Belajar Lagi",
                style: GoogleFonts.ubuntu(
                  textStyle: TextStyle(
                    fontSize: 14.sp,
                    color: Colors.black,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              Gap(10.sp),
              ElevatedButton(
                onPressed: () {
                  if (!mounted) return;
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(
                      builder:
                          (context) => ListGamePage(
                            nama: widget.nama,
                            asalsekolah: widget.asalsekolah,
                            idsiswa: widget.idsiswa,
                          ),
                    ),
                  );
                },
                child: Text(
                  "Ok",
                  style: GoogleFonts.exo(
                    textStyle: TextStyle(
                      fontSize: 14.sp,
                      color: Colors.black,
                      // fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ).show(context);
      // dialogInfo(
      //   context,
      //   IconsaxPlusBold.warning_2,
      //   "Kesempatan Kamu Habis, Ayo Belajar Lagi!",
      //   () {
      //     _resetGame(false);
      //     Navigator.pushReplacement(
      //       context,
      //       MaterialPageRoute(
      //         builder:
      //             (context) => ListGamePage(
      //               nama: widget.nama,
      //               asalsekolah: widget.asalsekolah,
      //             ),
      //       ),
      //     );
      //   },
      //   Colors.redAccent,
      // );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // backgroundColor: Colors.green[100],
      body: StreamBuilder<QuerySnapshot>(
        // Mengambil data rukun dan mengurutkannya berdasarkan ID asli untuk target
        stream:
            FirebaseFirestore.instance
                .collection('puzzle_rukun1')
                .orderBy('id')
                .limit(limit)
                .snapshots(),
        builder: (context, snapshot) {
          if (snapshot.hasError)
            return const Center(child: Text('Error memuat data'));
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }
          if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
            return const Center(child: Text('Data rukun kosong di Firestore'));
          }

          final correctDocs = snapshot.data!.docs;
          // Inisialisasi data acak sekali saja di awal
          _initializeGame(correctDocs);
          // _resetGame(correctDocs);
          bool isGameOver = _slots.values.every((element) => element != null);

          return SafeArea(
            child: Padding(
              padding: EdgeInsets.all(10.sp),
              child: Column(
                children: [
                  Container(
                    height: 10.h,
                    padding: EdgeInsets.all(15.sp),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(15.sp),
                      color: Colors.orange[100],
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        Column(
                          mainAxisAlignment: MainAxisAlignment.start,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Container(
                              child: Row(
                                children: [
                                  CircleAvatar(
                                    radius: 15.sp,
                                    backgroundColor: Colors.deepOrange[500],
                                    child: Icon(
                                      LineIcons.child,
                                      size: 18.sp,
                                      color: Colors.white,
                                    ),
                                  ),
                                  Card(
                                    color: HexColor('#7A5648'),
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(
                                        15.sp,
                                      ),
                                    ),
                                    child: Container(
                                      padding: EdgeInsets.symmetric(
                                        horizontal: 10.sp,
                                        vertical: 5.sp,
                                      ),
                                      child: Column(
                                        children: [
                                          Container(
                                            // padding: EdgeInsets.all(7.sp),
                                            child: Text(
                                              widget.nama
                                                  .toString()
                                                  .toUpperCase(),
                                              style: GoogleFonts.baloo2(
                                                textStyle: TextStyle(
                                                  fontSize: 12.sp,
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
                            ),
                            Container(
                              child: Row(
                                children: List.generate(3, (index) {
                                  return Icon(
                                    index < nyawa
                                        ? Icons.favorite
                                        : Icons.favorite_border,
                                    color: Colors.red,
                                    size: 20.sp,
                                  );
                                }),
                              ),
                            ),
                          ],
                        ),
                        Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Susun Rukun Shalat',
                              style: GoogleFonts.exo(
                                textStyle: TextStyle(
                                  fontSize: 16.sp,
                                  color: Colors.black,
                                  // fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                            Container(
                              padding: EdgeInsets.all(8.sp),
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(8.sp),
                                color: Colors.orange[400],
                              ),
                              child: Text(
                                'Level - $level',
                                style: GoogleFonts.ubuntu(
                                  textStyle: TextStyle(
                                    fontSize: 13.sp,
                                    color: Colors.black,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                        Container(
                          child: Row(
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
                                height: 3.h,
                              ),
                              Gap(10.sp),
                              Text(
                                scorex.toString(),
                                style: GoogleFonts.exo(
                                  textStyle: TextStyle(
                                    fontSize: 17.sp,
                                    color: Colors.white,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  Gap(17.sp),

                  // --- GRID / LIST SLOT TARGET ---
                  Expanded(
                    flex: 4,
                    child: ListView.separated(
                      itemCount: correctDocs.length,
                      separatorBuilder: (_, __) => const SizedBox(height: 10),
                      itemBuilder: (context, index) {
                        final correctData =
                            correctDocs[index].data() as Map<String, dynamic>;
                        final int targetId = correctData['id'];
                        final currentPlacedData = _slots[targetId];

                        return DragTarget<Map<String, dynamic>>(
                          onAcceptWithDetails: (details) {
                            // Validasi: Cek apakah ID item yang di-drag cocok dengan ID target
                            if (details.data['id'] == targetId) {
                              setState(() {
                                _slots[targetId] = details.data;
                                _shuffledOptions.removeWhere(
                                  (doc) =>
                                      (doc.data()
                                          as Map<String, dynamic>)['id'] ==
                                      targetId,
                                );
                              });

                              // TODO: Putar audio bacaan shalat di sini menggunakan url: details.data['audio_url']
                            } else {
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(
                                  content: Text('Salah urutan, coba lagi!'),
                                  backgroundColor: Colors.red,
                                ),
                              );
                              kurangNyawa();
                            }
                          },
                          builder: (context, candidateData, rejectedData) {
                            return Container(
                              height: 6.h,
                              decoration: BoxDecoration(
                                color:
                                    currentPlacedData != null
                                        ? Colors.green.withOpacity(0.2)
                                        : Colors.white,
                                borderRadius: BorderRadius.circular(12),
                                border: Border.all(
                                  color:
                                      currentPlacedData != null
                                          ? Colors.green
                                          : Colors.grey.shade300,
                                  width: 2,
                                ),
                              ),
                              child: Row(
                                children: [
                                  // const SizedBox(width: 15),
                                  Gap(12.sp),
                                  CircleAvatar(
                                    radius: 18.sp,
                                    backgroundColor: Colors.deepOrange[400],
                                    child: Text(
                                      '$targetId',
                                      style: GoogleFonts.ubuntu(
                                        fontSize: 15.sp,
                                        textStyle: TextStyle(
                                          // fontWeight: FontWeight.bold,
                                          color: Colors.white,
                                        ),
                                      ),
                                    ),
                                  ),
                                  Gap(13.sp),
                                  Text(
                                    currentPlacedData != null
                                        ? currentPlacedData['nama']
                                        : 'Tarik Rukun ke-$targetId ke sini',
                                    style: GoogleFonts.ubuntu(
                                      fontSize: 15.sp,
                                      textStyle: TextStyle(
                                        // fontWeight: FontWeight.bold,
                                        color:
                                            currentPlacedData != null
                                                ? Colors.black
                                                : Colors.grey,
                                      ),
                                    ),
                                  ),
                                  const Spacer(),
                                  if (currentPlacedData != null)
                                    const Icon(
                                      Icons.check_circle,
                                      color: Colors.green,
                                    ),
                                  const SizedBox(width: 15),
                                ],
                              ),
                            );
                          },
                        );
                      },
                    ),
                  ),

                  const Divider(),

                  // --- AREA POTONGAN PUZZLE (PILIHAN ACAK) ---
                  Expanded(
                    flex: 3,
                    child:
                        isGameOver
                            ? Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text(
                                  '🎉 Selamat! Kamu Selesai di level $level',
                                  style: GoogleFonts.ubuntu(
                                    textStyle: TextStyle(
                                      fontSize: 17.sp,
                                      color: Colors.black,
                                      // fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ),
                                const SizedBox(height: 10),
                                ElevatedButton(
                                  onPressed: () async {
                                    if (level == 6) {
                                      await _showGameCompletedDialog();
                                      return;
                                    }
                                    // if (level == 6) {
                                    //   await _simpanScorePuzzle(
                                    //     berhasil: true,
                                    //     levelTersimpan: level,
                                    //   );
                                    // }
                                    _resetGame(true);
                                    level++;
                                  },
                                  child: Text(
                                    'Main Level Selanjutnya',
                                    style: GoogleFonts.ubuntu(
                                      textStyle: TextStyle(
                                        fontSize: 14.sp,
                                        color: Colors.black,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            )
                            : Container(
                              // height: 50.h,
                              child: Wrap(
                                spacing: 15.sp,
                                runSpacing: 13.sp,
                                children:
                                    _shuffledOptions.map((doc) {
                                      final data =
                                          doc.data() as Map<String, dynamic>;
                                      return Draggable<Map<String, dynamic>>(
                                        data: data,
                                        feedback: Material(
                                          color: Colors.transparent,
                                          child: _buildPuzzlePiece(
                                            data,
                                            isDragging: true,
                                          ),
                                        ),
                                        childWhenDragging: Opacity(
                                          opacity: 0.4,
                                          child: _buildPuzzlePiece(data),
                                        ),
                                        child: _buildPuzzlePiece(data),
                                      );
                                    }).toList(),
                              ),
                            ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  // Widget kartu potongan puzzle
  Widget _buildPuzzlePiece(
    Map<String, dynamic> data, {
    bool isDragging = false,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
      decoration: BoxDecoration(
        color: Colors.teal.shade400,
        borderRadius: BorderRadius.circular(10),
        boxShadow: [
          if (isDragging)
            BoxShadow(
              color: Colors.black,
              blurRadius: 8,
              offset: const Offset(4, 4),
            ),
        ],
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Jika ada image_url dari Firebase, bisa tampilkan gambar mini di sini:
          // data['image_url'] != null ? Image.network(data['image_url'], width: 24) : Container(),
          Icon(Icons.accessibility_new, color: Colors.white, size: 17.sp),
          Gap(10.sp),
          Text(
            data['nama'],
            style: GoogleFonts.poppins(fontSize: 15.sp, color: Colors.white),
          ),
        ],
      ),
    );
  }
}
