import 'dart:async';
import 'package:flutter/material.dart';
import 'package:audioplayers/audioplayers.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:hexcolor/hexcolor.dart';
import 'package:line_icons/line_icons.dart';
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

  // Game States
  int _score = 0;
  int _lives = 3; // Tantangan: Anak punya 3 nyawa
  int _currentIndex = 0;
  int _timerSeconds = 15; // Tantangan: Waktu per soal 15 detik
  Timer? _timer;
  String? _selectedAudioPath;
  bool _isAnswered = false;

  // Bank Soal
  final List<SoalSholat> _daftarSoal = [
    SoalSholat(
      rukun: 'Takbiratul Ihram',
      gambarGerakan:
          'https://firebasestorage.googleapis.com/v0/b/sanak-app.firebasestorage.app/o/3.png?alt=media&token=2cf35a5a-2aff-4523-ad17-36f3f056b0d0',
      audioBenarPath: 'audio/takbir.mp3',
      pilihanAudio: [
        {'id': 'A', 'path': 'audio/rukuk.mp3'},
        {'id': 'B', 'path': 'audio/takbir.mp3'}, // Jawaban Benar
        {'id': 'C', 'path': 'audio/sujud.mp3'},
      ],
    ),
    SoalSholat(
      rukun: 'Rukuk',
      gambarGerakan: 'assets/images/rukuk.png',
      audioBenarPath: 'audio/rukuk.mp3',
      pilihanAudio: [
        {'id': 'A', 'path': 'audio/rukuk.mp3'}, // Jawaban Benar
        {'id': 'B', 'path': 'audio/itidal.mp3'},
        {'id': 'C', 'path': 'audio/sujud.mp3'},
      ],
    ),
  ];

  @override
  void initState() {
    super.initState();
    _mulaiLevel();
  }

  void _mulaiLevel() {
    _timerSeconds = 15;
    _isAnswered = false;
    _selectedAudioPath = null;
    _startTimer();
  }

  void _startTimer() {
    _timer?.cancel();
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      setState(() {
        if (_timerSeconds > 0) {
          _timerSeconds--;
        } else {
          // Waktu habis = Salah / Kurang Nyawa
          _timer?.cancel();
          _kurangiNyawa("Waktu Habis! ⏰");
        }
      });
    });
  }

  void _putarSuara(String path) async {
    await _audioPlayer.stop();
    // uncomment this
    await _audioPlayer.play(UrlSource(path));
  }

  void _pilihJawaban(String path) {
    if (_isAnswered) return;

    _timer?.cancel();
    setState(() {
      _isAnswered = true;
      _selectedAudioPath = path;

      if (path == _daftarSoal[_currentIndex].audioBenarPath) {
        _score += 100 + (_timerSeconds * 5); // Bonus skor dari sisa waktu!
        _putarSuara('audio/correct_effect.mp3'); // Efek suara hore/benar
      } else {
        _kurangiNyawa("Ups, Kurang Tepat! 😢");
      }
    });
  }

  void _kurangiNyawa(String alasan) {
    _lives--;
    _putarSuara('audio/wrong_effect.mp3'); // Efek suara salah

    if (_lives <= 0) {
      _gameOverDialog(
        tercapai: false,
        pesan: "Kesempatan kamu habis! Ayo coba belajar lagi.",
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(alasan),
          backgroundColor: Colors.redAccent,
          duration: const Duration(seconds: 1),
        ),
      );
      _isAnswered = true; // Paksa lanjut ke soal berikutnya
    }
  }

  void _nextSoal() {
    if (_currentIndex < _daftarSoal.length - 1) {
      setState(() {
        _currentIndex++;
      });
      _mulaiLevel();
    } else {
      _gameOverDialog(
        tercapai: true,
        pesan: "Hebat! Kamu hafal semua bacaan Sholat! 🌟",
      );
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
    _timer?.cancel();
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
    _timer?.cancel();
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
                // Timer Detik
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 6,
                  ),
                  decoration: BoxDecoration(
                    color: _timerSeconds < 5 ? Colors.red : Colors.blue,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Text(
                    '⏰ $_timerSeconds s',
                    style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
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
                        'Bagaimana bacaan gerakan ini? 🤔',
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
                          child: Image.network(
                            soal.gambarGerakan,
                            height: 20.h,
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
              'Dengarkan & Pilih Suara yang Benar 👇',
              textAlign: TextAlign.center,
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children:
                  soal.pilihanAudio.map((audio) {
                    bool isCorrectPath = audio['path'] == soal.audioBenarPath;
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
                          onPressed: () => _putarSuara(audio['path']!),
                          child: Icon(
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
                              _isAnswered
                                  ? null
                                  : () => _pilihJawaban(audio['path']!),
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
                onPressed: _nextSoal,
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
