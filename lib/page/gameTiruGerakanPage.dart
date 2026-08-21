import 'package:flutter/material.dart';
import 'package:audioplayers/audioplayers.dart';
import 'package:flame_audio/flame_audio.dart';
import 'package:gap/gap.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:sanak_app/functions/appSettings.dart';
import 'package:sanak_app/functions/appAudio.dart';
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
  bool _isAudioLoading = false;
  bool _gameStarted = false;
  String? _pilihanSholat;

  final Map<String, int> _rakaatCount = {
    'Subuh': 2,
    'Zuhur': 4,
    'Ashar': 4,
    'Magrib': 3,
    'Isya': 4,
  };

  final List<Map<String, String>> _defaultGerakan = [
    {
      'gerakan': 'Takbiratul Ihram',
      'arab': 'اللهُ أَكْبَرُ',
      'latin': 'Allahu Akbar',
      'instruksi':
          'Angkat kedua tangan sejajar telinga/bahu sambil mengucapkan "Allahu Akbar" dengan semangat!',
      'audio':
          'https://firebasestorage.googleapis.com/v0/b/sanak-app.firebasestorage.app/o/audiorukun%2Ftakbiratul_ihram.mp3?alt=media&token=891039b9-ec70-44f8-8fdd-45fcb624130f',
      'image':
          'https://firebasestorage.googleapis.com/v0/b/sanak-app.firebasestorage.app/o/tirugerakan%2Ftakbir.png?alt=media&token=7c1762fe-2559-4ba1-b7b7-03ba0a9e17fd',
    },
    {
      'gerakan': 'Membaca Doa Iftitah',
      'arab':
          'كَبِيْرًا وَالْحَمْدُ لِلّٰهِ كَثِيْرًا وَسُبْحَانَ اللّٰهِ بُكْرَةً وَأَصِيْلًا',
      'latin':
          'Kabiiraw walhamdu lillaahi katsiiraa, wa subhaanallaahi bukrataw wa ashiilaa',
      'instruksi':
          'Sedekapkan tangan di dada, lalu baca doa pembuka sholat dengan tenang.',
      'audio': '',
      'image':
          'https://firebasestorage.googleapis.com/v0/b/sanak-app.firebasestorage.app/o/tirugerakan%2Fsedekap.png?alt=media&token=387e23c0-0f8e-4a8b-9ceb-fe44a92dd38b',
    },
    {
      'gerakan': 'Membaca Surah Al-Fatihah',
      'arab':
          'بِسْمِ اللّٰهِ الرَّحْمٰنِ الرَّحِيْمِ ۝ الْحَمْدُ لِلّٰهِ رَبِّ الْعٰلَمِيْنَ ۝',
      'latin': 'Bismillahir rahmanir rahim. Alhamdu lillahi rabbil \'alamin',
      'instruksi':
          'Tetap bersedekap dan baca pembuka Al-Qur\'an ini dengan suara lembut.',
      'audio': '',
      'image':
          'https://firebasestorage.googleapis.com/v0/b/sanak-app.firebasestorage.app/o/tirugerakan%2Fsedekap.png?alt=media&token=387e23c0-0f8e-4a8b-9ceb-fe44a92dd38b',
    },
    {
      'gerakan': 'Ruku\'',
      'arab': 'سُبْحَانَ رَبِّيَ الْعَظِيمِ وَبِحَمْدِهِ',
      'latin': 'Subhana Rabbiyal Azhimi wa bihamdih',
      'instruksi':
          'Bungkukkan badan hingga punggung lurus, pegang lutut, lalu sebutkan bacaannya.',
      'audio':
          'https://firebasestorage.googleapis.com/v0/b/sanak-app.firebasestorage.app/o/audiorukun%2Frukuk.mp3?alt=media&token=f2ee8022-18d9-46cd-a519-0610a306a4e6',
      'image':
          'https://firebasestorage.googleapis.com/v0/b/sanak-app.firebasestorage.app/o/tirugerakan%2Frukuk.png?alt=media&token=659538a8-f3fa-4e5b-b942-d4e9795ecdf6',
    },
    {
      'gerakan': 'I\'tidal',
      'arab': 'سَمِعَ اللهُ لِمَنْ حَمِدَهُ',
      'latin': 'Sami\'allahu liman hamidah',
      'instruksi':
          'Bangkit berdiri tegak seperti pahlawan, lalu dengarkan dan ucapkan pujian pada Allah.',
      'audio':
          'https://firebasestorage.googleapis.com/v0/b/sanak-app.firebasestorage.app/o/audiorukun%2Fsamiallah.mp3?alt=media&token=3277ab8f-deb1-4947-959f-2f86e30bdf91',
      'image':
          'https://firebasestorage.googleapis.com/v0/b/sanak-app.firebasestorage.app/o/tirugerakan%2Fiktidal.png?alt=media&token=c28bc93f-6be2-4e9c-97a6-3f9e04c99139',
    },
    {
      'gerakan': 'Doa Iktidal',
      'arab': 'رَبَّنَا وَلَكَ الْحَمْدُ',
      'latin': 'Rabbanaa wa lakal hamdu',
      'instruksi':
          'Bangkit berdiri tegak seperti pahlawan, lalu dengarkan dan ucapkan pujian pada Allah.',
      'audio':
          'https://firebasestorage.googleapis.com/v0/b/sanak-app.firebasestorage.app/o/audiorukun%2Frabbanawalakalhamd.mp3?alt=media&token=24fa4624-fc18-43ed-8fb8-a61296afb01e',
      'image':
          'https://firebasestorage.googleapis.com/v0/b/sanak-app.firebasestorage.app/o/tirugerakan%2Fiktidal.png?alt=media&token=c28bc93f-6be2-4e9c-97a6-3f9e04c99139',
    },
    {
      'gerakan': 'Sujud Pertama',
      'arab': 'سُبْحَانَ رَبِّيَ الْأَعْلَى وَبِحَمْدِهِ',
      'latin': 'Subhana Rabbiyal A\'la wa bihamdih',
      'instruksi':
          'Turunkan dahi dan hidung ke sajadah dengan lembut, lalu baca pujian keagungan Allah.',
      'audio':
          'https://firebasestorage.googleapis.com/v0/b/sanak-app.firebasestorage.app/o/audiorukun%2Fsujud.mp3?alt=media&token=448d00ef-bc3e-44b1-884e-f4eb3570465d',
      'image':
          'https://firebasestorage.googleapis.com/v0/b/sanak-app.firebasestorage.app/o/tirugerakan%2Fsujud.png?alt=media&token=f9fdc1a2-ed68-4164-8159-d87e92f50de8',
    },
    {
      'gerakan': 'Duduk di Antara Dua Sujud',
      'arab':
          'رَبِّ اغْفِرْ لِي وَارْحَمْنِي وَاجْبُرْنِي وَارْفَعْنِي وَارْزُقْنِي وَاهْدِنِي وَعَافِنِي وَاعْفُ عَنِّي',
      'latin':
          'Rabbighfir lii warhamnii wajburnii warfa\'nii warzuqnii wahdinii wa \'aafinii wa\'fu \'annii',
      'instruksi':
          'Duduk sejenak dengan tenang, letakkan tangan di atas paha, dan pohonlah ampunan serta kebaikan.',
      'audio':
          'https://firebasestorage.googleapis.com/v0/b/sanak-app.firebasestorage.app/o/audiorukun%2Frabbirfrli.mp3?alt=media&token=5f84f335-881a-41ac-b8e8-1a850a6dbdc5',
      'image':
          'https://firebasestorage.googleapis.com/v0/b/sanak-app.firebasestorage.app/o/tirugerakan%2Fduduk%20antara.png?alt=media&token=3f3cc5d4-d4f1-40f6-8019-80f1740d5183',
    },
    {
      'gerakan': 'Sujud Kedua',
      'arab': 'سُبْحَانَ رَبِّيَ الْأَعْلَى وَبِحَمْدِهِ',
      'latin': 'Subhana Rabbiyal A\'la wa bihamdih',
      'instruksi':
          'Sujud sekali lagi dengan penuh khusyuk seperti sujud yang pertama.',
      'audio':
          'https://firebasestorage.googleapis.com/v0/b/sanak-app.firebasestorage.app/o/audiorukun%2Fsujud.mp3?alt=media&token=448d00ef-bc3e-44b1-884e-f4eb3570465d',
      'image':
          'https://firebasestorage.googleapis.com/v0/b/sanak-app.firebasestorage.app/o/tirugerakan%2Fsujud.png?alt=media&token=f9fdc1a2-ed68-4164-8159-d87e92f50de8',
    },
    {
      'gerakan': 'Tasyahud Awal',
      'arab':
          'التَّحِيَّاتُ الْمُبَارَكَاتُ الصَّلَوَاتُ الطَّيِّبَاتُ لِلَّهِ',
      'latin': 'At-tahiyyaatul mubaarakaatus shalawaatut thayyibaatu lillaah',
      'instruksi':
          'Duduk di rakaat kedua, angkat jari telunjuk kanan, dan baca penghormatan kepada Allah.',
      'audio': '',
      'image':
          'https://firebasestorage.googleapis.com/v0/b/sanak-app.firebasestorage.app/o/tirugerakan%2Ftahyat%20awal.png?alt=media&token=a915ec80-26b2-4aae-bcf5-418dbd1997fe',
    },
    {
      'gerakan': 'Tasyahud Akhir',
      'arab':
          'التَّحِيَّاتُ الْمُبَارَكَاتُ الصَّلَوَاتُ الطَّيِّبَاتُ لِلَّهِ ... اللَّهُمَّ صَلِّ عَلَى مُحَمَّدٍ',
      'latin':
          'At-tahiyyaatul mubaarakaatus shalawaatut thayyibaatu lillaah ... Allaahumma shalli \'alaa Muhammad',
      'instruksi':
          'Duduk di akhir sholat, tunjukkan jari telunjuk, dan kirimkan shalawat untuk Nabi Muhammad SAW.',
      'audio': '',
      'image':
          'https://firebasestorage.googleapis.com/v0/b/sanak-app.firebasestorage.app/o/tirugerakan%2Ftahyat%20awal.png?alt=media&token=a915ec80-26b2-4aae-bcf5-418dbd1997fe',
    },
    {
      'gerakan': 'Salam',
      'arab': 'السَّلاَمُ عَلَيْكُمْ وَرَحْمَةُ اللهِ',
      'latin': 'Assalamu alaikum wa rahmatullah',
      'instruksi':
          'Tengokkan kepala ke kanan lalu ke kiri sambil mengucapkan salam dengan senyuman dan sopan.',
      'audio': '',
      'image': 'https://placehold.co/800x500/png?text=Salam',
    },
  ];

  late final Map<String, List<Map<String, String>>> _sholatGerakan = {
    'Subuh': _defaultGerakan,
    'Zuhur': _defaultGerakan,
    'Ashar': _defaultGerakan,
    'Magrib': _defaultGerakan,
    'Isya': _defaultGerakan,
  };

  List<Map<String, String>> get _currentGerakanList {
    if (_pilihanSholat != null && _sholatGerakan.containsKey(_pilihanSholat)) {
      final list = _sholatGerakan[_pilihanSholat]!;
      if (list.isNotEmpty) {
        return list;
      }
    }
    return _defaultGerakan;
  }

  int get _totalGerakan => _currentGerakanList.length;

  String _getGerakanImageUrl(Map<String, String> step) {
    final image = (step['image'] ?? '').trim();
    if (image.isNotEmpty) {
      return image;
    }
    final encoded = Uri.encodeComponent(step['gerakan'] ?? 'Gerakan');
    return 'https://placehold.co/800x500/png?text=$encoded';
  }

  @override
  void initState() {
    super.initState();
    AppAudio.register(_audioPlayer);
    _stopRunningBackgroundMusic();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      dialogPilihJadwal();
    });
  }

  Future<void> _stopRunningBackgroundMusic() async {
    try {
      await FlameAudio.bgm.stop();
    } catch (e) {
      debugPrint('Gagal menghentikan musik latar: $e');
    }
  }

  @override
  void dispose() {
    AppAudio.unregister(_audioPlayer);
    _audioPlayer.dispose();
    super.dispose();
  }

  void _playAudio() async {
    if (!await AppSettings.isSoundEnabled()) return;

    await _audioPlayer.stop();
    final audioPath =
        (_currentGerakanList[_currentIndex]['audio'] ?? '').trim();
    if (audioPath.isEmpty) {
      setState(() {
        _isPlaying = false;
        _isAudioLoading = false;
      });
      return;
    }

    if (mounted) {
      setState(() {
        _isAudioLoading = true;
      });
    }

    try {
      final uri = Uri.tryParse(audioPath);
      final isUrl =
          uri != null && (uri.scheme == 'http' || uri.scheme == 'https');

      if (isUrl) {
        await _audioPlayer.play(UrlSource(audioPath));
      } else {
        await _audioPlayer.play(AssetSource(audioPath));
      }
      if (mounted) {
        setState(() {
          _isPlaying = true;
          _isAudioLoading = false;
        });
      }
    } catch (e) {
      debugPrint('Audio belum siap atau file tidak ditemukan: $e');
      if (mounted) {
        setState(() {
          _isPlaying = false;
          _isAudioLoading = false;
        });
      }
    }
  }

  void _nextGerakan() {
    if (_currentIndex < _totalGerakan - 1) {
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
        return StatefulBuilder(
          builder: (BuildContext context, StateSetter setDialogState) {
            return AlertDialog(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(24),
              ),
              backgroundColor: Colors.teal[50],
              title: Text(
                'Pilih Sholat Yuk! 🎈',
                style: GoogleFonts.nunito(
                  textStyle: TextStyle(
                    fontSize: 18.sp,
                    color: Colors.teal[900],
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              content: SizedBox(
                width: 82.w,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      "Pilih sholat yang ingin kamu tiru gerakannya Ayo belajar dengan tema kartun lucu!",
                      style: GoogleFonts.nunito(
                        textStyle: TextStyle(
                          fontSize: 13.sp,
                          color: Colors.black87,
                        ),
                      ),
                    ),
                    const SizedBox(height: 16),
                    ConstrainedBox(
                      constraints: BoxConstraints(maxHeight: 34.h),
                      child: SingleChildScrollView(
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children:
                              _rakaatCount.keys.map((key) {
                                return RadioListTile<String>(
                                  title: Text(
                                    key,
                                    style: GoogleFonts.nunito(
                                      textStyle: TextStyle(
                                        fontSize: 17.sp,
                                        color: Colors.purple,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ),
                                  subtitle: Text(
                                    '${_rakaatCount[key]} rakaat',
                                    style: GoogleFonts.nunito(
                                      textStyle: TextStyle(
                                        fontSize: 13.sp,
                                        color: Colors.grey[700],
                                      ),
                                    ),
                                  ),
                                  value: key,
                                  groupValue: _pilihanSholat,
                                  activeColor: Colors.teal,
                                  onChanged: (String? value) {
                                    setDialogState(() {
                                      _pilihanSholat = value;
                                    });
                                  },
                                );
                              }).toList(),
                        ),
                      ),
                    ),
                    const SizedBox(height: 12),
                    ElevatedButton(
                      onPressed:
                          _pilihanSholat == null
                              ? null
                              : () {
                                setState(() {
                                  _currentIndex = 0;
                                  _gameStarted = true;
                                });
                                Navigator.of(context).pop();
                                _playAudio();
                              },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.teal,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16),
                        ),
                        minimumSize: Size(double.infinity, 50),
                      ),
                      child: Text(
                        'Ayo Mulai!',
                        style: GoogleFonts.nunito(
                          textStyle: TextStyle(
                            fontSize: 16.sp,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        );
      },
    );
  }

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
              'Yeay! Kamu Hebat! 🌟',
              style: TextStyle(fontWeight: FontWeight.bold, color: Colors.teal),
            ),
            content: Text(
              "Kamu sudah selesai bergerak sholat ${_pilihanSholat ?? 'Subuh'} Ayo ulang lagi supaya makin lancar!",
              style: GoogleFonts.nunito(
                textStyle: TextStyle(fontSize: 14.sp, color: Colors.black87),
              ),
            ),
            actions: [
              Center(
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.of(context).pop();
                    Navigator.of(context).pop();
                  },
                  style: ElevatedButton.styleFrom(backgroundColor: Colors.teal),
                  child: Text(
                    'Selesai',
                    style: GoogleFonts.nunito(
                      textStyle: TextStyle(
                        fontSize: 14.sp,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final currentStep = _currentGerakanList[_currentIndex];
    final prayer = _pilihanSholat ?? 'Sholat';

    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Meniru Gerakan Solat',
          style: GoogleFonts.ubuntu(
            textStyle: TextStyle(
              fontSize: 17.sp,
              color: Colors.white,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        backgroundColor: Colors.teal,
        foregroundColor: Colors.white,
        elevation: 0,
      ),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFFB2F7EF), Color(0xFFD9F8FF)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 18.0, vertical: 12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Container(
                  padding: const EdgeInsets.all(16),
                  margin: const EdgeInsets.only(bottom: 12),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(24),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.teal.withOpacity(0.15),
                        blurRadius: 16,
                        offset: const Offset(0, 8),
                      ),
                    ],
                  ),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: Colors.teal[100],
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(
                          Icons.self_improvement,
                          size: 32,
                          color: Colors.teal,
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Sholat: $prayer',
                              style: GoogleFonts.ubuntu(
                                textStyle: TextStyle(
                                  fontSize: 17.sp,
                                  color: Colors.teal[900],
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                            // const SizedBox(height: 6),
                            Text(
                              'Ayo tiru gerakan $prayer sebanyak ${_rakaatCount[_pilihanSholat] ?? 2} rakaat dengan senyuman!',
                              style: GoogleFonts.nunito(
                                textStyle: TextStyle(
                                  fontSize: 12.sp,
                                  color: Colors.grey[700],
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 14,
                          vertical: 10,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.teal[50],
                          borderRadius: BorderRadius.circular(16),
                        ),
                        child: Text(
                          '${_currentIndex + 1}/$_totalGerakan',
                          style: GoogleFonts.nunito(
                            textStyle: TextStyle(
                              fontSize: 15.sp,
                              color: Colors.teal[900],
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                LinearProgressIndicator(
                  value: (_currentIndex + 1) / _totalGerakan,
                  backgroundColor: Colors.teal[100],
                  valueColor: const AlwaysStoppedAnimation<Color>(Colors.teal),
                  minHeight: 10,
                ),
                // const SizedBox(height: 18),
                Gap(11.sp),
                Expanded(
                  flex: 3,
                  child: Container(
                    padding: const EdgeInsets.all(15),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(30),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.teal.withOpacity(0.12),
                          blurRadius: 18,
                          offset: const Offset(0, 10),
                        ),
                      ],
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        ClipRRect(
                          borderRadius: BorderRadius.circular(18),
                          child: Image.network(
                            _getGerakanImageUrl(currentStep),
                            height: 19.h,
                            width: double.infinity,
                            fit: BoxFit.fitHeight,
                            loadingBuilder: (context, child, loadingProgress) {
                              if (loadingProgress == null) {
                                return child;
                              }
                              return SizedBox(
                                height: 19.h,
                                child: const Center(
                                  child: CircularProgressIndicator(
                                    color: Colors.teal,
                                  ),
                                ),
                              );
                            },
                            errorBuilder: (context, error, stackTrace) {
                              return SizedBox(
                                height: 19.h,
                                child: const Center(
                                  child: Icon(
                                    Icons.image_not_supported,
                                    size: 56,
                                    color: Colors.teal,
                                  ),
                                ),
                              );
                            },
                          ),
                        ),
                        Gap(8.sp),
                        Text(
                          currentStep['gerakan']!,
                          textAlign: TextAlign.center,
                          style: GoogleFonts.nunito(
                            textStyle: TextStyle(
                              fontSize: 18.sp,
                              fontWeight: FontWeight.bold,
                              color: Colors.teal[900],
                            ),
                          ),
                        ),
                        // const SizedBox(height: 12),
                        Text(
                          currentStep['instruksi']!,
                          textAlign: TextAlign.center,
                          style: GoogleFonts.nunito(
                            textStyle: TextStyle(
                              fontSize: 15.sp,
                              color: Colors.grey[700],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 18),
                Expanded(
                  flex: 2,
                  child: Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(
                        colors: [Color(0xFFE2F7FD), Color(0xFFF8FCFF)],
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                      ),
                      borderRadius: BorderRadius.circular(24),
                      border: Border.all(color: Colors.teal.shade100),
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          currentStep['arab']!,
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: 17.sp,
                            fontWeight: FontWeight.bold,
                            color: Colors.black87,
                          ),
                        ),
                        // Gap(8.sp),
                        Text(
                          currentStep['latin']!,
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: 16.sp,
                            color: Colors.black54,
                          ),
                        ),
                        // const SizedBox(height: 14),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            IconButton(
                              onPressed:
                                  (currentStep['audio']?.isNotEmpty == true &&
                                          !_isAudioLoading)
                                      ? _playAudio
                                      : null,
                              icon:
                                  _isAudioLoading
                                      ? const SizedBox(
                                        width: 24,
                                        height: 24,
                                        child: CircularProgressIndicator(
                                          strokeWidth: 2.5,
                                          color: Colors.teal,
                                        ),
                                      )
                                      : Icon(
                                        _isPlaying
                                            ? Icons.volume_up_rounded
                                            : Icons.volume_off_rounded,
                                        color: Colors.teal,
                                        size: 32,
                                      ),
                            ),
                            const SizedBox(width: 8),
                            Text(
                              currentStep['audio']?.isNotEmpty == true
                                  ? (_isAudioLoading
                                      ? 'Memuat Audio...'
                                      : 'Dengar Bacaan')
                                  : 'Tidak ada audio',
                              style: GoogleFonts.nunito(
                                textStyle: TextStyle(
                                  fontSize: 14.sp,
                                  color: Colors.grey[700],
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 18),
                ElevatedButton(
                  onPressed: _nextGerakan,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.teal,
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(18),
                    ),
                  ),
                  child: Text(
                    _currentIndex == _totalGerakan - 1
                        ? 'Selesai Sholat ✨'
                        : 'Sudah Tiru, Lanjutkan! ➡️',
                    style: GoogleFonts.ubuntu(
                      textStyle: TextStyle(
                        fontSize: 16.sp,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
              ],
            ),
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
