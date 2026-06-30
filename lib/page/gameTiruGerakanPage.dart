import 'package:flutter/material.dart';
import 'package:audioplayers/audioplayers.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:sizer/sizer.dart';

// Gunakan model data yang telah dibuat sebelumnya
class GameTiruGerakanPage extends StatefulWidget {
  const GameTiruGerakanPage({super.key});

  @override
  State<GameTiruGerakanPage> createState() => _SimulatorSholatPageState();
}

class _SimulatorSholatPageState extends State<GameTiruGerakanPage> {
  final AudioPlayer _audioPlayer = AudioPlayer();
  int _currentIndex = 0;
  bool _isPlaying = false;
  String? pilihansholat;
  // 1. Daftar data gerakan dan bacaan sholat (Contoh 3 gerakan pertama)
  final List<Map<String, String>> _daftarRukun = [
    {
      'gerakan': 'Takbiratul Ihram',
      'arab': 'اللهُ أَكْبَرُ',
      'latin': 'Allahu Akbar',
      'instruksi':
          'Angkat kedua tangan sejajar telinga (laki-laki) atau dada (perempuan) lalu tirukan bacaannya!',
      'audio': 'audio/takbir.mp3',
    },
    {
      'gerakan': 'Ruku\'',
      'arab': 'سُبْحَانَ رَبِّيَ الْعَظِيمِ وَبِحَمْدِهِ',
      'latin': 'Subhana Rabbiyal Azhimi wa bihamdih (3x)',
      'instruksi':
          'Bungkukkan badanmu 90 derajat, pegang lutut dengan tangan, lalu tirukan bacaannya!',
      'audio': 'audio/ruku.mp3',
    },
    {
      'gerakan': 'I\'tidal',
      'arab': 'سَمِعَ اللهُ لِمَنْ حَمِدَهُ',
      'latin': 'Sami\'allahu liman hamidah',
      'instruksi':
          'Berdiri tegak kembali setelah ruku\', angkat tanganmu, lalu tirukan bacaannya!',
      'audio': 'audio/itidal.mp3',
    },
  ];
  @override
  void initState() {
    super.initState();

    _playAudio(); // Putar audio gerakan pertama saat game dimulai
  }

  @override
  void dispose() {
    _audioPlayer.dispose();
    super.dispose();
  }

  // 2. Fungsi memutar audio bacaan
  void _playAudio() async {
    await _audioPlayer.stop();
    // Pastikan file mp3 sudah ditaruh di folder assets/audio/
    String audioPath = _daftarRukun[_currentIndex]['audio']!;
    try {
      await _audioPlayer.play(AssetSource(audioPath));
      setState(() => _isPlaying = true);
    } catch (e) {
      print("Audio belum siap atau file tidak ditemukan: $e");
    }
    if (mounted) {
      dialogPilihJadwal();
    }
  }

  // 3. Fungsi lanjut ke gerakan berikutnya
  void _nextGerakan() {
    if (_currentIndex < _daftarRukun.length - 1) {
      setState(() {
        _currentIndex++;
      });
      _playAudio();
    } else {
      _showSelesaiDialog();
    }
  }

  void dialogPilihJadwal() {
    showDialog(
      barrierDismissible: false,
      context: context,
      builder: (BuildContext context) {
        // --- Bungkus AlertDialog dengan StatefulBuilder ---
        return StatefulBuilder(
          builder: (BuildContext context, StateSetter setDialogState) {
            return AlertDialog(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
              ),
              title: Text(
                'Pilih Sholat Yang Ingin Kamu Tunaikan Ya.! 🌟',
                // textAlign: Center,
                style: GoogleFonts.nunito(
                  textStyle: TextStyle(
                    fontSize: 16.sp,
                    color: Colors.green,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              content: StatefulBuilder(
                builder: (BuildContext context, setState) {
                  return Container(
                    height: 43.h,
                    child: Column(
                      children: [
                        SizedBox(
                          height: 35.h,
                          width: double.maxFinite,
                          child: ListView(
                            shrinkWrap: true,
                            children: [
                              RadioListTile(
                                title: Text(
                                  "Subuh",
                                  style: GoogleFonts.nunito(
                                    textStyle: TextStyle(
                                      fontSize: 17.sp,
                                      color: Colors.purple,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ),
                                value: "Subuh",
                                groupValue: pilihansholat,
                                onChanged: (String? value) {
                                  setState(() {
                                    pilihansholat = value;
                                  });
                                },
                              ),
                              RadioListTile(
                                title: Text(
                                  "Zuhur",
                                  style: GoogleFonts.nunito(
                                    textStyle: TextStyle(
                                      fontSize: 17.sp,
                                      color: Colors.purple,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ),
                                value: "Zuhur",
                                groupValue: pilihansholat,
                                onChanged: (String? value) {
                                  setState(() {
                                    pilihansholat = value;
                                  });
                                },
                              ),
                              RadioListTile(
                                title: Text(
                                  "Ashar",
                                  style: GoogleFonts.nunito(
                                    textStyle: TextStyle(
                                      fontSize: 17.sp,
                                      color: Colors.purple,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ),
                                value: "Ashar",
                                groupValue: pilihansholat,
                                onChanged: (String? value) {
                                  setState(() {
                                    pilihansholat = value;
                                  });
                                },
                              ),
                              RadioListTile(
                                title: Text(
                                  "Magrib",
                                  style: GoogleFonts.nunito(
                                    textStyle: TextStyle(
                                      fontSize: 17.sp,
                                      color: Colors.purple,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ),
                                value: "Magrib",
                                groupValue: pilihansholat,
                                onChanged: (String? value) {
                                  setState(() {
                                    pilihansholat = value;
                                  });
                                },
                              ),
                              RadioListTile(
                                title: Text(
                                  "Isya",
                                  style: GoogleFonts.nunito(
                                    textStyle: TextStyle(
                                      fontSize: 17.sp,
                                      color: Colors.purple,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ),
                                value: "Isya",
                                groupValue: pilihansholat,
                                onChanged: (String? value) {
                                  setState(() {
                                    pilihansholat = value;
                                  });
                                },
                              ),
                            ],
                          ),
                        ),

                        Center(
                          child: Visibility(
                            visible: pilihansholat != null ? true : false,
                            child: ElevatedButton(
                              onPressed: () {
                                Navigator.of(context).pop();
                                // Navigator.of(
                                //   context,
                                // ).pop(); // Kembali ke menu utama daftar game
                              },
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.green,
                              ),
                              child: const Text(
                                'Ayo Mulai Kerjakan !',
                                style: TextStyle(color: Colors.white),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
            );
          },
        );
      },
    );
  }

  // 4. Dialog selamat jika selesai semua gerakan
  void _showSelesaiDialog() {
    _audioPlayer.stop();
    showDialog(
      context: context,
      barrierDismissible: false,
      builder:
          (context) => AlertDialog(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(20),
            ),
            title: const Text(
              'Alhamdulillah! 🌟',
              // textAlign: Center,
              style: TextStyle(
                fontWeight: FontWeight.bold,
                color: Colors.green,
              ),
            ),
            content: const Text(
              'Hebat sekali! Kamu sudah meniru semua gerakan dan bacaan sholat dengan lengkap.',
              // textAlign: Center,
            ),
            actions: [
              Center(
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.of(context).pop();
                    Navigator.of(
                      context,
                    ).pop(); // Kembali ke menu utama daftar game
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.green,
                  ),
                  child: const Text(
                    'Selesai & Ambil Reward',
                    style: TextStyle(color: Colors.white),
                  ),
                ),
              ),
            ],
          ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final rukunSakarang = _daftarRukun[_currentIndex];

    return Scaffold(
      appBar: AppBar(
        title: Text('Belajar Gerakan: ${rukunSakarang['gerakan']}'),
        backgroundColor: Colors.teal,
        foregroundColor: Colors.white,
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Progres Indicator (Menunjukkan anak ada di step berapa)
              LinearProgressIndicator(
                value: (_currentIndex + 1) / _daftarRukun.length,
                backgroundColor: Colors.grey[300],
                color: Colors.teal,
                minHeight: 10,
              ),
              const SizedBox(height: 10),
              Text(
                'Gerakan ${_currentIndex + 1} dari ${_daftarRukun.length}',
                textAlign: TextAlign.end,
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),

              // --- AREA ANIMASI/GAMBAR GERAKAN ---
              Expanded(
                flex: 3,
                child: Container(
                  margin: const EdgeInsets.symmetric(vertical: 15),
                  decoration: BoxDecoration(
                    color: Colors.teal[50],
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(color: Colors.teal.shade200, width: 2),
                  ),
                  child: Center(
                    // Gantilah placeholder ini dengan Image.asset atau Lottie.asset gambar gerakan Anda
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Icon(
                          Icons.accessibility_new,
                          size: 100,
                          color: Colors.teal,
                        ),
                        Padding(
                          padding: const EdgeInsets.all(12.0),
                          child: Text(
                            rukunSakarang['instruksi']!,
                            // textAlign: Center,
                            style: TextStyle(
                              fontSize: 16,
                              color: Colors.teal[900],
                              fontStyle: FontStyle.italic,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),

              // --- AREA BACAAN ARAB & LATIN ---
              Expanded(
                flex: 2,
                child: Card(
                  elevation: 4,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(15),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(15.0),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          rukunSakarang['arab']!,
                          // textAlign: Center,
                          style: const TextStyle(
                            fontSize: 32,
                            fontWeight: FontWeight.bold,
                            color: Colors.black87,
                          ),
                        ),
                        const SizedBox(height: 10),
                        Text(
                          rukunSakarang['latin']!,
                          // textAlign: Center,
                          style: const TextStyle(
                            fontSize: 16,
                            color: Colors.grey,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        IconButton(
                          icon: Icon(
                            _isPlaying ? Icons.volume_up : Icons.volume_off,
                            color: Colors.teal,
                            size: 30,
                          ),
                          onPressed: _playAudio,
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 20),

              // --- TOMBOL NAVIGASI ---
              ElevatedButton(
                onPressed: _nextGerakan,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.teal,
                  padding: const EdgeInsets.symmetric(vertical: 15),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      _currentIndex == _daftarRukun.length - 1
                          ? 'Selesai Sholat ✨'
                          : 'Saya Sudah Tiru, Lanjut! ➡️',
                      style: const TextStyle(
                        fontSize: 18,
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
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
  }
}

Widget _textbutton({required String tite, VoidCallback? ontap}) {
  return TextButton(
    onPressed: () {},
    child: Text(
      tite,
      style: GoogleFonts.nunito(
        textStyle: TextStyle(
          fontSize: 17.sp,
          color: Colors.purple,
          fontWeight: FontWeight.bold,
        ),
      ),
    ),
  );
}
