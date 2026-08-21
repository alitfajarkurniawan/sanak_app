import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:sanak_app/page/berandaPageV2.dart';
import 'package:sizer/sizer.dart';

class BelajarPage extends StatefulWidget {
  const BelajarPage({
    Key? key,
    required this.nama,
    required this.asalsekolah,
    this.childId,
  }) : super(key: key);
  final String nama;
  final String asalsekolah;
  final String? childId;

  @override
  State<BelajarPage> createState() => _BelajarPageState();
}

class _BelajarPageState extends State<BelajarPage> {
  // Data materi sholat dimuat dari collection materi_sholat, field 'rukun'
  List<Map<String, dynamic>> _daftarMateri = [];
  bool _isLoadingMateri = true;

  Future<void> _fetchDaftarMateri() async {
    // try {
    final childId = widget.childId;
    List<Map<String, dynamic>> rukun;

    DocumentReference<Map<String, dynamic>>? progressRef;
    if (childId != null && childId.isNotEmpty) {
      progressRef = FirebaseFirestore.instance
          .collection('progress_belajar_sholat')
          .doc(childId);
      final progressDoc = await progressRef.get();

      if (progressDoc.exists && progressDoc.data()?['rukun'] != null) {
        // Sudah pernah mulai belajar, ambil progres yang tersimpan
        rukun = List<Map<String, dynamic>>.from(
          (progressDoc.data()!['rukun'] as List).map(
            (item) => Map<String, dynamic>.from(item as Map),
          ),
        );
      } else {
        rukun = await _fetchRukunDariMateriSholat();
        // Pertama kali belajar, simpan progres awal ke progress_belajar_sholat
        await progressRef.set({
          'idsiswa': childId,
          'asalsekolah': widget.asalsekolah,
          'nama': widget.nama,
          'rukun': rukun,
        });
      }
    } else {
      rukun = await _fetchRukunDariMateriSholat();
    }

    if (!mounted) return;
    if (rukun.isEmpty) {
      setState(() => _isLoadingMateri = false);
      return;
    }
    setState(() {
      _daftarMateri =
          rukun.map((item) {
            return {
              'id': item['id'],
              'judul': item['judul'],
              'status': item['status'] ?? false,
              // 'warna': Color(item['warna']),
              'arab': item['arab'],
              'indonesia': item['indonesia'],
              'arti': item['arti'],
            };
          }).toList();
      _isLoadingMateri = false;
    });
    // } catch (e) {
    //   if (!mounted) return;
    //   setState(() => _isLoadingMateri = false);
    // }
  }

  Future<List<Map<String, dynamic>>> _fetchRukunDariMateriSholat() async {
    final snapshot =
        await FirebaseFirestore.instance
            .collection('materi_sholat')
            .limit(1)
            .get();
    if (snapshot.docs.isEmpty) return [];
    return List<Map<String, dynamic>>.from(
      (snapshot.docs.first.get('rukun') as List).map(
        (item) => Map<String, dynamic>.from(item as Map),
      ),
    );
  }

  Future<void> _saveProgress() async {
    final childId = widget.childId;
    if (childId == null || childId.isEmpty) return;
    await FirebaseFirestore.instance
        .collection('progress_belajar_sholat')
        .doc(childId)
        .set({
          'idsiswa': childId,
          'asalsekolah': widget.asalsekolah,
          'nama': widget.nama,
          'rukun': _daftarMateri,
        }, SetOptions(merge: true));
  }

  @override
  void initState() {
    super.initState();
    _fetchDaftarMateri();
  }

  // Fungsi untuk menghitung jumlah gerakan yang sudah selesai
  int get _jumlahSelesai =>
      _daftarMateri.where((materi) => materi['status'] == true).length;

  // Fungsi untuk menandai materi sudah selesai dipelajari
  void _toggleStatus(int index) {
    setState(() {
      _daftarMateri[index]['status'] = true;
    });
    _saveProgress();
  }

  void _showNiatSholatDialog(BuildContext context, int index) {
    final List<Map<String, String>> niatOptions = [
      {
        'judul': 'Subuh (2 rakaat)',
        'arab':
            'أُصَلِّي فَرْضَ الصُّبْحِ رَكْعَتَيْنِ مُسْتَقْبِلَ الْقِبْلَةِ أَدَاءً لِلَّهِ تَعَالَى',
        'indonesia':
            "Ushallī fardhas-subhi rak'ataini mustaqbilal-qiblati adā'an lillāhi ta'ālā",
        'arti':
            "Aku berniat shalat fardhu Subuh dua rakaat menghadap kiblat karena Allah Ta'ala",
      },
      {
        'judul': 'Dzuhur (4 rakaat)',
        'arab':
            "أُصَلِّي فَرْضَ الظُّهْرِ أَرْبَعَ رَكَعَاتٍ مُسْتَقْبِلَ الْقِبْلَةِ أَدَاءً لِلَّهِ تَعَالَى",
        'indonesia':
            "Ushallī fardhadh-dhuhri arba'a raka'ātin mustaqbilal-qiblati adā'an lillāhi ta'ālā",
        'arti':
            "Aku berniat shalat fardhu Dzuhur empat rakaat menghadap kiblat karena Allah Ta'ala.",
      },
      {
        'judul': 'Ashar (4 rakaat)',
        'arab':
            "أُصَلِّي فَرْضَ الْعَصْرِ أَرْبَعَ رَكَعَاتٍ مُسْتَقْبِلَ الْقِبْلَةِ أَدَاءً لِلَّهِ تَعَالَى",
        'indonesia':
            "Ushallī fardhal-'asri arba'a raka'ātin mustaqbilal-qiblati adā'an lillāhi ta'ālā",
        'arti':
            "Aku berniat shalat fardhu Ashar empat rakaat menghadap kiblat karena Allah Ta'ala",
      },
      {
        'judul': 'Maghrib (3 rakaat)',
        'arab':
            "أُصَلِّي فَرْضَ الْمَغْرِبِ ثَلَاثَ رَكَعَاتٍ مُسْتَقْبِلَ الْقِبْلَةِ أَدَاءً لِلَّهِ تَعَالَى",
        'indonesia':
            "Ushallī fardhal-maghribi thalātha raka'ātin mustaqbilal-qiblati adā'an lillāhi ta'ālā",
        'arti':
            "Aku berniat shalat fardhu Maghrib tiga rakaat menghadap kiblat karena Allah Ta'ala",
      },
      {
        'judul': 'Isya (4 rakaat)',
        'arab':
            "أُصَلِّي فَرْضَ الْعِشَاءِ أَرْبَعَ رَكَعَاتٍ مُسْتَقْبِلَ الْقِبْلَةِ أَدَاءً لِلَّهِ تَعَالَى",
        'indonesia':
            "Ushallī fardhal-'ishā'i arba'a raka'ātin mustaqbilal-qiblati adā'an lillāhi ta'ālā.",
        'arti':
            "Aku berniat shalat fardhu Isya empat rakaat menghadap kiblat karena Allah Ta'ala.",
      },
    ];

    int selectedOption = 0;

    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text(
            'Niat Sholat',
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
          content: StatefulBuilder(
            builder: (context, setState) {
              final pilihan = niatOptions[selectedOption];
              return SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Pilih jenis sholat:',
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 8),
                    Column(
                      children: List.generate(niatOptions.length, (
                        optionIndex,
                      ) {
                        return RadioListTile<int>(
                          title: Text(niatOptions[optionIndex]['judul']!),
                          value: optionIndex,
                          groupValue: selectedOption,
                          onChanged: (value) {
                            setState(() {
                              selectedOption = value!;
                            });
                          },
                        );
                      }),
                    ),
                    const Divider(),
                    const SizedBox(height: 8),
                    const Text(
                      'Bacaan Bahasa Arab:',
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      pilihan['arab']!,
                      style: const TextStyle(fontSize: 16),
                    ),
                    const SizedBox(height: 16),
                    const Text(
                      'Bacaan Bahasa Indonesia:',
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      pilihan['indonesia']!,
                      style: const TextStyle(fontSize: 16),
                    ),
                    const SizedBox(height: 16),
                    const Text(
                      'Artinya:',
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      pilihan['arti']!,
                      style: const TextStyle(fontSize: 16),
                    ),
                  ],
                ),
              );
            },
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Tutup'),
            ),
            TextButton(
              onPressed: () {
                _toggleStatus(index);
                Navigator.pop(context);
              },
              child: const Text('Tandai Selesai'),
            ),
          ],
        );
      },
    );
  }

  void _showMateriDialog(BuildContext context, int index) {
    final materi = _daftarMateri[index];

    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text(
            materi['judul'],
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
          content: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Bacaan Bahasa Arab:',
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 8),
                Text(materi['arab'], style: const TextStyle(fontSize: 16)),
                const SizedBox(height: 16),
                const Text(
                  'Bacaan Bahasa Indonesia:',
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 8),
                Text(materi['indonesia'], style: const TextStyle(fontSize: 16)),
                const SizedBox(height: 16),
                const Text(
                  'Artinya:',
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 8),
                Text(materi['arti'], style: const TextStyle(fontSize: 16)),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Tutup'),
            ),
            TextButton(
              onPressed: () {
                _toggleStatus(index);
                Navigator.pop(context);
              },
              child: const Text('Tandai Selesai'),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    double progressValue =
        _daftarMateri.isEmpty ? 0 : _jumlahSelesai / _daftarMateri.length;

    return Scaffold(
      backgroundColor: const Color(
        0xFFF9FBE7,
      ), // Latar belakang cerah & ramah anak
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.transparent,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new, color: Color(0xFF33691E)),
          onPressed: () {
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(
                builder: (context) => BerandaPageV2(nama: widget.nama),
              ),
            );
          },
        ),
        title: const Text(
          'Belajar Sholat Yuk!',
          style: TextStyle(
            color: Color(0xFF33691E),
            fontWeight: FontWeight.bold,
            fontSize: 22,
          ),
        ),
        centerTitle: true,
      ),
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // --- HEADER: PROGRESS BOARD DI UPDATE OTOMATIS ---
            Container(
              margin: const EdgeInsets.all(16),
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(24),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.05),
                    blurRadius: 10,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: Row(
                children: [
                  const CircleAvatar(
                    radius: 30,
                    backgroundColor: Color(0xFFDCEDC8),
                    child: Text('👦', style: TextStyle(fontSize: 32)),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          _jumlahSelesai == _daftarMateri.length
                              ? 'Masya Allah, Kamu Hebat!'
                              : 'Hebat, Selangkah Lagi!',
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: Color(0xFF558B2F),
                          ),
                        ),
                        const SizedBox(height: 6),
                        ClipRRect(
                          borderRadius: BorderRadius.circular(10),
                          child: LinearProgressIndicator(
                            value: progressValue,
                            minHeight: 12,
                            backgroundColor: const Color(0xFFF1F8E9),
                            valueColor: const AlwaysStoppedAnimation<Color>(
                              Color(0xFF7CB342),
                            ),
                          ),
                        ),
                        const SizedBox(height: 6),
                        Text(
                          '$_jumlahSelesai dari ${_daftarMateri.length} gerakan selesai dipelajari',
                          style: const TextStyle(
                            fontSize: 12,
                            color: Colors.grey,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 20, vertical: 8),
              child: Text(
                'Pilih Gerakan Sholat:',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF33691E),
                ),
              ),
            ),

            // --- GRID DAFTAR MATERI DENGAN SETSTATE ---
            Expanded(
              child:
                  _isLoadingMateri
                      ? const Center(child: CircularProgressIndicator())
                      : GridView.builder(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 8,
                        ),
                        gridDelegate:
                            const SliverGridDelegateWithFixedCrossAxisCount(
                              crossAxisCount: 2,
                              crossAxisSpacing: 16,
                              mainAxisSpacing: 16,
                              childAspectRatio: 0.95,
                            ),
                        itemCount: _daftarMateri.length,
                        itemBuilder: (context, index) {
                          final item = _daftarMateri[index];
                          final bool isSelesai = item['status'];

                          return AnimatedContainer(
                            duration: const Duration(milliseconds: 250),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(24),
                              border: Border.all(
                                color:
                                    isSelesai
                                        ? const Color(0xFF8BC34A)
                                        : Colors.transparent,
                                width: 2.5,
                              ),
                              boxShadow: [
                                BoxShadow(
                                  color:
                                      isSelesai
                                          ? const Color(
                                            0xFF8BC34A,
                                          ).withOpacity(0.1)
                                          : Colors.black.withOpacity(0.04),
                                  blurRadius: 8,
                                  offset: const Offset(0, 4),
                                ),
                              ],
                            ),
                            child: Material(
                              color: Colors.transparent,
                              child: InkWell(
                                borderRadius: BorderRadius.circular(24),
                                onTap: () {
                                  if (item['id'] == '1') {
                                    _showNiatSholatDialog(context, index);
                                  } else {
                                    _showMateriDialog(context, index);
                                  }
                                },
                                child: Padding(
                                  padding: EdgeInsets.all(13.sp),
                                  child: Column(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        children: [
                                          CircleAvatar(
                                            radius: 14,
                                            backgroundColor: const Color(
                                              0xFFF1F8E9,
                                            ),
                                            child: Text(
                                              item['id'],
                                              style: const TextStyle(
                                                fontSize: 12,
                                                fontWeight: FontWeight.bold,
                                                color: Color(0xFF558B2F),
                                              ),
                                            ),
                                          ),
                                          Icon(
                                            isSelesai
                                                ? Icons.check_circle
                                                : Icons.radio_button_unchecked,
                                            color:
                                                isSelesai
                                                    ? const Color(0xFF8BC34A)
                                                    : Colors.grey,
                                            size: isSelesai ? 26 : 20,
                                          ),
                                        ],
                                      ),
                                      Container(
                                        height: 35.sp,
                                        width: 35.sp,
                                        decoration: BoxDecoration(
                                          color: Colors.green[100],
                                          // color: Color(item['warna'] as int),
                                          borderRadius: BorderRadius.circular(
                                            16,
                                          ),
                                        ),
                                        child: const Center(
                                          child: Icon(
                                            Icons.accessibility_new_rounded,
                                            size: 40,
                                            color: Color(0xFF558B2F),
                                          ),
                                        ),
                                      ),
                                      Text(
                                        item['judul'],
                                        textAlign: TextAlign.center,
                                        style: TextStyle(
                                          fontWeight: FontWeight.bold,
                                          fontSize: 14.sp,
                                          color: Color(0xFF37474F),
                                        ),
                                        maxLines: 3,
                                        overflow: TextOverflow.ellipsis,
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                          );
                        },
                      ),
            ),
          ],
        ),
      ),
    );
  }
}
