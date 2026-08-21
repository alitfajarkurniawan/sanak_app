import 'dart:async';
import 'package:flutter/material.dart';
import 'package:audioplayers/audioplayers.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flame_audio/flame_audio.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:hexcolor/hexcolor.dart';
import 'package:line_icons/line_icons.dart';
import 'package:sanak_app/functions/appSettings.dart';
import 'package:sanak_app/functions/appAudio.dart';
import 'package:sizer/sizer.dart';

class SoalSholat {
  final String rukun;
  final String gambarGerakan; // Path ke image rukun sholat
  final String audioBenarPath; // File audio jawaban benar
  final List<Map<String, String>>
  pilihanAudio; // List berisi label & path audio

  SoalSholat({
    required this.rukun,
    required this.gambarGerakan,
    required this.audioBenarPath,
    required this.pilihanAudio,
  });
}

class GameTebakBacaanPage extends StatefulWidget {
  const GameTebakBacaanPage({
    super.key,
    required this.nama,
    required this.asalsekolah,
  });
  final String nama;
  final String asalsekolah;

  @override
  State<GameTebakBacaanPage> createState() => _GameTebakBacaanPageState();
}

class _GameTebakBacaanPageState extends State<GameTebakBacaanPage> {
  final AudioPlayer _audioPlayer = AudioPlayer();

  static const String _takbirUrl =
      'https://firebasestorage.googleapis.com/v0/b/sanak-app.firebasestorage.app/o/audiorukun%2Ftakbiratul_ihram.mp3?alt=media&token=891039b9-ec70-44f8-8fdd-45fcb624130f';
  static const String _rukukUrl =
      'https://firebasestorage.googleapis.com/v0/b/sanak-app.firebasestorage.app/o/audiorukun%2Frukuk.mp3?alt=media&token=f2ee8022-18d9-46cd-a519-0610a306a4e6';
  static const String _itidalUrl =
      'https://firebasestorage.googleapis.com/v0/b/sanak-app.firebasestorage.app/o/audiorukun%2Fsamiallah.mp3?alt=media&token=3277ab8f-deb1-4947-959f-2f86e30bdf91';
  static const String _sujudUrl =
      'https://firebasestorage.googleapis.com/v0/b/sanak-app.firebasestorage.app/o/audiorukun%2Fsujud.mp3?alt=media&token=448d00ef-bc3e-44b1-884e-f4eb3570465d';
  static const String _dudukAntaraDuaSujudUrl =
      'https://firebasestorage.googleapis.com/v0/b/sanak-app.firebasestorage.app/o/audiorukun%2Frabbirfrli.mp3?alt=media&token=5f84f335-881a-41ac-b8e8-1a850a6dbdc5';

  // Game States
  int _score = 0;
  int _lives = 3; // Tantangan: Anak punya 3 nyawa
  int _currentIndex = 0;
  String? _selectedAudioPath;
  bool _isAnswered = false;
  bool _isAudioLoading = false;
  String? _loadingAudioPath;
  bool _isFinalizingResult = false;

  // Bank Soal
  final List<SoalSholat> _daftarSoal = [
    SoalSholat(
      rukun: 'Takbiratul Ihram',
      gambarGerakan:
          'https://firebasestorage.googleapis.com/v0/b/sanak-app.firebasestorage.app/o/3.png?alt=media&token=2cf35a5a-2aff-4523-ad17-36f3f056b0d0',
      audioBenarPath: _takbirUrl,
      pilihanAudio: [
        {'id': 'A', 'path': _rukukUrl, 'benar': 'false'},
        {'id': 'B', 'path': _takbirUrl, 'benar': 'true'}, // Jawaban Benar
        {'id': 'C', 'path': _sujudUrl, 'benar': 'false'},
      ],
    ),
    SoalSholat(
      rukun: 'Rukuk',
      gambarGerakan:
          'https://firebasestorage.googleapis.com/v0/b/sanak-app.firebasestorage.app/o/5.png?alt=media&token=0de611ac-6e7b-4bfa-97b1-4599bd3d5551',
      audioBenarPath: _rukukUrl,
      pilihanAudio: [
        {'id': 'A', 'path': _rukukUrl, 'benar': 'true'}, // Jawaban Benar
        {'id': 'B', 'path': _itidalUrl, 'benar': 'false'},
        {'id': 'C', 'path': _sujudUrl, 'benar': 'false'},
      ],
    ),
    SoalSholat(
      rukun: 'Iktidal',
      gambarGerakan:
          'https://firebasestorage.googleapis.com/v0/b/sanak-app.firebasestorage.app/o/6.png?alt=media&token=5c1f70ff-4727-4b4b-a5ca-c1ade65fa30c',
      audioBenarPath: _itidalUrl,
      pilihanAudio: [
        {'id': 'A', 'path': _sujudUrl, 'benar': 'false'},
        {'id': 'B', 'path': _itidalUrl, 'benar': 'true'},
        {'id': 'C', 'path': _rukukUrl, 'benar': 'false'},
      ],
    ),
    SoalSholat(
      rukun: 'Sujud',
      gambarGerakan:
          'https://firebasestorage.googleapis.com/v0/b/sanak-app.firebasestorage.app/o/7.png?alt=media&token=4b352f16-b045-400b-89f8-c8ad4a181ec1',
      audioBenarPath: _sujudUrl,
      pilihanAudio: [
        {'id': 'A', 'path': _takbirUrl, 'benar': 'false'},
        {'id': 'B', 'path': _dudukAntaraDuaSujudUrl, 'benar': 'false'},
        {'id': 'C', 'path': _sujudUrl, 'benar': 'true'},
      ],
    ),
    SoalSholat(
      rukun: 'Duduk di antara dua sujud',
      gambarGerakan:
          'https://firebasestorage.googleapis.com/v0/b/sanak-app.firebasestorage.app/o/8.png?alt=media&token=5cd04729-410f-4aa1-a02a-f09e62460f77',
      audioBenarPath: _dudukAntaraDuaSujudUrl,
      pilihanAudio: [
        {'id': 'A', 'path': _dudukAntaraDuaSujudUrl, 'benar': 'true'},
        {'id': 'B', 'path': _itidalUrl, 'benar': 'false'},
        {'id': 'C', 'path': _sujudUrl, 'benar': 'false'},
      ],
    ),
  ];

  @override
  void initState() {
    super.initState();
    AppAudio.register(_audioPlayer);
    _stopBackgroundMusic();
    _mulaiLevel();
  }

  Future<void> _stopBackgroundMusic() async {
    try {
      await FlameAudio.bgm.stop();
    } catch (e) {
      debugPrint('Gagal menghentikan musik latar: $e');
    }
  }

  void _mulaiLevel() {
    _isAnswered = false;
    _selectedAudioPath = null;
    _isAudioLoading = false;
    _loadingAudioPath = null;
  }

  Future<void> _putarSuara(String path, {bool showLoading = false}) async {
    final cleanedPath = path.trim();
    if (cleanedPath.isEmpty) return;
    if (!await AppSettings.isSoundEnabled()) return;

    if (showLoading && _isAudioLoading) return;

    if (showLoading && mounted) {
      setState(() {
        _isAudioLoading = true;
        _loadingAudioPath = cleanedPath;
      });
    }

    try {
      await _audioPlayer.stop();
      final uri = Uri.tryParse(cleanedPath);
      final isUrl =
          uri != null && (uri.scheme == 'http' || uri.scheme == 'https');

      if (isUrl) {
        await _audioPlayer.play(UrlSource(cleanedPath));
      } else {
        await _audioPlayer.play(AssetSource(cleanedPath));
      }
    } catch (e) {
      debugPrint('Gagal memutar suara: $e');
    } finally {
      if (showLoading && mounted) {
        setState(() {
          _isAudioLoading = false;
          _loadingAudioPath = null;
        });
      }
    }
  }

  Future<void> _pilihJawaban(Map<String, String> jawaban) async {
    if (_isAnswered || _isAudioLoading) return;

    final path = jawaban['path'] ?? '';
    final isBenar = jawaban['benar'] == 'true';
    setState(() {
      _isAnswered = true;
      _selectedAudioPath = path;

      if (isBenar) {
        _score += 5;
      }
    });

    if (isBenar) {
      _putarSuara('audio/correct_effect.mp3'); // Efek suara hore/benar
    } else {
      _putarSuara('audio/wrong_effect.mp3'); // Efek suara salah
    }

    await _showHasilJawabanDialog(isBenar: isBenar);

    if (!mounted) return;
    if (!isBenar) {
      _kurangiNyawa();
    } else {
      if (_currentIndex >= _daftarSoal.length - 1) {
        _finalizeScoreAndShowDialog();
      }
    }
  }

  Future<void> _saveFinalScore() async {
    await FirebaseFirestore.instance.collection('score_tebak_bacaan').add({
      'nama': widget.nama,
      'asal_sekolah': widget.asalsekolah,
      'score': _score,
      'lives_tersisa': _lives,
      'total_soal': _daftarSoal.length,
      'created_at': FieldValue.serverTimestamp(),
    });
  }

  Future<void> _finalizeScoreAndShowDialog() async {
    if (_isFinalizingResult) return;
    _isFinalizingResult = true;

    try {
      await _saveFinalScore();
    } catch (e) {
      debugPrint('Gagal menyimpan skor akhir: $e');
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Skor akhir gagal disimpan. Coba lagi nanti.'),
            backgroundColor: Colors.redAccent,
          ),
        );
      }
    }

    if (!mounted) return;
    _gameOverDialog(
      tercapai: true,
      pesan: "Hebat! Kamu hafal semua bacaan Sholat! 🌟",
    );
    _isFinalizingResult = false;
  }

  Future<void> _showHasilJawabanDialog({required bool isBenar}) async {
    final title = isBenar ? 'Benar! ✅' : 'Salah! ❌';
    final pesan =
        isBenar ? 'Jawaban tepat. Bintang +5 🌟' : 'Belum tepat. Bintang +0';

    await showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) {
        return AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          title: Text(title, textAlign: TextAlign.center),
          content: Text(
            pesan,
            textAlign: TextAlign.center,
            style: const TextStyle(fontSize: 16),
          ),
          actions: [
            Center(
              child: ElevatedButton(
                onPressed: () => Navigator.of(context).pop(),
                style: ElevatedButton.styleFrom(backgroundColor: Colors.amber),
                child: const Text('OK', style: TextStyle(color: Colors.white)),
              ),
            ),
          ],
        );
      },
    );
  }

  void _kurangiNyawa() {
    _lives--;

    if (_lives <= 0) {
      _gameOverDialog(
        tercapai: false,
        pesan: "Kesempatan kamu habis! Ayo coba belajar lagi.",
      );
    }
  }

  void _nextSoal() {
    if (_currentIndex < _daftarSoal.length - 1) {
      setState(() {
        _currentIndex++;
      });
      _mulaiLevel();
    } else {
      _finalizeScoreAndShowDialog();
    }
  }

  void _resetGame() {
    setState(() {
      _score = 0;
      _lives = 3;
      _currentIndex = 0;
    });
    _mulaiLevel();
  }

  void _gameOverDialog({required bool tercapai, required String pesan}) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder:
          (context) => AlertDialog(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(20),
            ),
            title: Text(
              tercapai ? '🏆 GAME SELESAI 🏆' : '💀 GAME OVER 💀',
              textAlign: TextAlign.center,
            ),
            content: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  pesan,
                  textAlign: TextAlign.center,
                  style: const TextStyle(fontSize: 16),
                ),
                const SizedBox(height: 15),
                Text(
                  'Skor Akhir: $_score',
                  style: const TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: Colors.amber,
                  ),
                ),
              ],
            ),
            actions: [
              Center(
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.amber,
                    shape: const StadiumBorder(),
                  ),
                  onPressed: () {
                    Navigator.pop(context);
                    _resetGame();
                  },
                  child: const Text(
                    'Main Lagi 🔄',
                    style: TextStyle(color: Colors.white),
                  ),
                ),
              ),
            ],
          ),
    );
  }

  @override
  void dispose() {
    AppAudio.unregister(_audioPlayer);
    _audioPlayer.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final soal = _daftarSoal[_currentIndex];

    return Scaffold(
      backgroundColor: Colors.orange.shade50, // Tema petualangan ceria
      // appBar: AppBar(
      //   title: const Text('Petualangan Detektif Sholat 🕵️‍♂️'),
      //   backgroundColor: Colors.amber.shade700,
      //   centerTitle: true,
      // ),
      body: Padding(
        padding: EdgeInsets.only(
          top: 27.sp,
          bottom: 35.sp,
          left: 15.sp,
          right: 15.sp,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Status Bar: Nyawa, Waktu, Skor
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
                            // padding: EdgeInsets.all(7.sp),
                            child: Text(
                              widget.nama.toString().toUpperCase(),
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
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                // Nyawa Bentuk Hati ❤️
                Row(
                  children: List.generate(3, (index) {
                    return Icon(
                      index < _lives ? Icons.favorite : Icons.favorite_border,
                      color: Colors.red,
                      size: 30,
                    );
                  }),
                ),
                Text(
                  '⭐ $_score',
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),

            // TANTANGAN NYATA: Gambar Rukun Sholat Yang Ditanyakan
            Expanded(
              flex: 4,
              child: Card(
                elevation: 6,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(15.0),
                  child: Column(
                    children: [
                      Text(
                        'Bagaimana bacaan gerakan ini?',
                        style: TextStyle(
                          fontSize: 18,
                          color: Colors.grey.shade700,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 10),
                      Text(
                        soal.rukun,
                        style: const TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                          color: Colors.amber,
                        ),
                      ),
                      const SizedBox(height: 10),
                      // Placeholder Gambar (Nanti bisa diganti Image.asset)
                      Expanded(
                        child: Container(
                          width: double.infinity,
                          decoration: BoxDecoration(
                            color: Colors.grey.shade200,
                            borderRadius: BorderRadius.circular(15),
                          ),
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(15),
                            child: Image.network(
                              soal.gambarGerakan,
                              height: 20.h,
                              fit: BoxFit.cover,
                              loadingBuilder: (
                                context,
                                child,
                                loadingProgress,
                              ) {
                                if (loadingProgress == null) {
                                  return child;
                                }

                                return Center(
                                  child: Column(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      SizedBox(
                                        width: 32,
                                        height: 32,
                                        child: CircularProgressIndicator(
                                          strokeWidth: 3,
                                          color: Colors.amber.shade700,
                                        ),
                                      ),
                                      const SizedBox(height: 10),
                                      Text(
                                        'Memuat gambar...',
                                        style: TextStyle(
                                          color: Colors.grey.shade700,
                                          fontWeight: FontWeight.w600,
                                        ),
                                      ),
                                    ],
                                  ),
                                );
                              },
                              errorBuilder: (context, error, stackTrace) {
                                return Center(
                                  child: Column(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      Icon(
                                        Icons.broken_image_outlined,
                                        color: Colors.grey.shade600,
                                        size: 42,
                                      ),
                                      const SizedBox(height: 8),
                                      Text(
                                        'Gambar gagal dimuat',
                                        style: TextStyle(
                                          color: Colors.grey.shade700,
                                          fontWeight: FontWeight.w600,
                                        ),
                                      ),
                                    ],
                                  ),
                                );
                              },
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            const SizedBox(height: 20),

            // OPSI JAWABAN: Berupa Tombol Suara (Speaker)
            const Text(
              'Dengarkan & Pilih Suara yang Benar',
              textAlign: TextAlign.center,
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children:
                  soal.pilihanAudio.map((audio) {
                    bool isCorrectPath = audio['benar'] == 'true';
                    bool isSelectedMe = _selectedAudioPath == audio['path'];

                    Color buttonBg = Colors.white;
                    if (_isAnswered) {
                      if (isCorrectPath)
                        buttonBg = Colors.green; // Jawaban benar menyala hijau
                      if (isSelectedMe && !isCorrectPath)
                        buttonBg =
                            Colors.red; // Jika anak salah klik, menyala merah
                    }

                    return Column(
                      children: [
                        ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            shape: const CircleBorder(),
                            padding: const EdgeInsets.all(20),
                            backgroundColor: buttonBg,
                            side: BorderSide(
                              color: Colors.amber.shade400,
                              width: 3,
                            ),
                          ),
                          onPressed:
                              _isAudioLoading
                                  ? null
                                  : () => _putarSuara(
                                    audio['path']!,
                                    showLoading: true,
                                  ),
                          child:
                              (_isAudioLoading &&
                                      _loadingAudioPath == audio['path'])
                                  ? const SizedBox(
                                    width: 32,
                                    height: 32,
                                    child: CircularProgressIndicator(
                                      strokeWidth: 3,
                                      color: Colors.white,
                                    ),
                                  )
                                  : Icon(
                                    Icons.volume_up,
                                    size: 40,
                                    color:
                                        buttonBg == Colors.white
                                            ? Colors.amber.shade800
                                            : Colors.white,
                                  ),
                        ),
                        const SizedBox(height: 8),
                        // Tombol Kunci untuk Memilih
                        ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.amber,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10),
                            ),
                          ),
                          onPressed:
                              (_isAnswered || _isAudioLoading)
                                  ? null
                                  : () => _pilihJawaban(audio),
                          child: Text(
                            'Pilih ${audio['id']}',
                            style: const TextStyle(color: Colors.white),
                          ),
                        ),
                      ],
                    );
                  }).toList(),
            ),

            const SizedBox(height: 15),

            // Tombol Lanjut Soal
            if (_isAnswered && _lives > 0)
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.green,
                  padding: const EdgeInsets.symmetric(vertical: 12),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(15),
                  ),
                ),
                onPressed: _isAudioLoading ? null : _nextSoal,
                child: const Text(
                  'Lanjut Petualangan! ➡️',
                  style: TextStyle(fontSize: 18, color: Colors.white),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
