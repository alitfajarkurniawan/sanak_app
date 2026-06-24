import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:gap/gap.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:iconsax_plus/iconsax_plus.dart';
import 'package:sanak_app/widgets/dialogInfo.dart';
import 'package:sizer/sizer.dart';

class GamePuzzleRukunPagev2 extends StatefulWidget {
  const GamePuzzleRukunPagev2({super.key});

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

  void kurangNyawa() {
    setState(() {
      nyawa = nyawa - 1;
    });

    if (nyawa == 0) {
      dialogInfo(
        context,
        IconsaxPlusBold.warning_2,
        "Kesempatan Kamu Habis, Ayo Belajar Lagi!",
        () {
          _resetGame(false);
        },
        Colors.redAccent,
      );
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
                    height: 9.h,
                    padding: EdgeInsets.all(15.sp),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(15.sp),
                      color: Colors.orange[100],
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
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
                              padding: EdgeInsets.all(7.sp),
                              decoration: BoxDecoration(
                                color: Colors.amberAccent,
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
                              height: 65,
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
                                  const SizedBox(width: 15),
                                  CircleAvatar(
                                    backgroundColor: Colors.teal,
                                    child: Text(
                                      '$targetId',
                                      style: const TextStyle(
                                        color: Colors.white,
                                      ),
                                    ),
                                  ),
                                  const SizedBox(width: 15),
                                  Text(
                                    currentPlacedData != null
                                        ? currentPlacedData['nama']
                                        : 'Tarik rukun ke-$targetId ke sini',
                                    style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                      color:
                                          currentPlacedData != null
                                              ? Colors.black
                                              : Colors.grey,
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
                    flex: 2,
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
                                  onPressed: () {
                                    _resetGame(true);
                                    level++;
                                  },
                                  child: Text(
                                    'Main Lagi',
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
                            : Wrap(
                              spacing: 10,
                              runSpacing: 10,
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
              color: Colors.black.withOpacity(0.3),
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
          const Icon(Icons.accessibility_new, color: Colors.white, size: 18),
          const SizedBox(width: 8),
          Text(
            data['nama'],
            style: const TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }
}
