import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:intl/intl.dart';

String buildCheckInDocId({
  required String nama,
  required String asalsekolah,
  required String tanggal,
}) {
  final safeNama = nama.trim().toLowerCase().replaceAll(
    RegExp(r'[^a-z0-9]+'),
    '_',
  );
  final safeSekolah = asalsekolah.trim().toLowerCase().replaceAll(
    RegExp(r'[^a-z0-9]+'),
    '_',
  );
  return '${safeNama}_${tanggal}_$safeSekolah';
}

Map<String, dynamic> buildCheckInPayload({
  required String nama,
  required String asalsekolah,
  required String tanggal,
  required String sholatKey,
  required bool currentStatus,
  required int bonusBintang,
}) {
  return {
    'nama': nama,
    'asalsekolah': asalsekolah,
    'tanggal': tanggal,
    sholatKey: !currentStatus,
    'terakhirUpdate': FieldValue.serverTimestamp(),
    'totalBintang': FieldValue.increment(bonusBintang),
  };
}

class CheckInSholatPage extends StatefulWidget {
  // ID Unik anak/user yang login

  const CheckInSholatPage({
    Key? key,
    required this.nama,
    required this.asalsekolah,
  }) : super(key: key);
  final String nama;
  final String asalsekolah;

  @override
  State<CheckInSholatPage> createState() => _CheckInSholatPageState();
}

class _CheckInSholatPageState extends State<CheckInSholatPage> {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  late DateTime _selectedDate;
  late String _formattedDateKey; // Digunakan sebagai Document ID (YYYY-MM-DD)

  // List nama sholat, kunci field di Firestore, ikon, dan warna tema kartunya
  final List<Map<String, dynamic>> _daftarSholat = [
    {
      'key': 'subuh',
      'title': 'Subuh',
      'icon': Icons.wb_twilight_rounded,
      'color': Colors.indigo[100],
      'accentColor': Colors.indigo,
    },
    {
      'key': 'dzuhur',
      'title': 'Dzuhur',
      'icon': Icons.wb_sunny_rounded,
      'color': Colors.orange[100],
      'accentColor': Colors.orange[700],
    },
    {
      'key': 'ashar',
      'title': 'Ashar',
      'icon': Icons.wb_cloudy_rounded,
      'color': Colors.amber[100],
      'accentColor': Colors.amber[800],
    },
    {
      'key': 'maghrib',
      'title': 'Maghrib',
      'icon': Icons.nights_stay_rounded,
      'color': Colors.red[100],
      'accentColor': Colors.red[700],
    },
    {
      'key': 'isya',
      'title': 'Isya',
      'icon': Icons.dark_mode_rounded,
      'color': Colors.blueGrey[100],
      'accentColor': Colors.blueGrey[800],
    },
  ];

  @override
  void initState() {
    super.initState();
    _selectedDate = DateTime.now();
    _updateDateKey();
  }

  // Mengubah tanggal ke format YYYY-MM-DD sebagai referensi dokumen Firestore
  void _updateDateKey() {
    _formattedDateKey = DateFormat('yyyy-MM-dd').format(_selectedDate);
  }

  String _currentDocId() {
    return buildCheckInDocId(
      nama: widget.nama,
      asalsekolah: widget.asalsekolah,
      tanggal: _formattedDateKey,
    );
  }

  // Fungsi mengubah status check-in langsung ke Firebase
  Future<void> _toggleCheckIn(String sholatKey, bool currentStatus) async {
    final docRef = _firestore.collection('checkINs').doc(_currentDocId());

    try {
      int bonusBintang =
          !currentStatus ? 10 : -10; // Dapat 10 bintang tiap sholat

      await docRef.set(
        buildCheckInPayload(
          nama: widget.nama,
          asalsekolah: widget.asalsekolah,
          tanggal: _formattedDateKey,
          sholatKey: sholatKey,
          currentStatus: currentStatus,
          bonusBintang: bonusBintang,
        ),
        SetOptions(merge: true),
      );

      // Menampilkan feedback ceria bagi anak
      if (!currentStatus && mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Row(
              children: const [
                Text(
                  '🌟 Barakallah! Kamu dapat +10 Bintang! 🌟',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontFamily: 'Fredoka',
                  ),
                ),
              ],
            ),
            backgroundColor: Colors.orange[800],
            duration: const Duration(seconds: 2),
            behavior: SnackBarBehavior.floating,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(15),
            ),
          ),
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Waduh, ada kendala koneksi: $e')),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF1F8E9), // Latar hijau pastel
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.transparent,
        title: const Text(
          'Jurnal Sholatku 🌟',
          style: TextStyle(
            color: Color(0xFF33691E),
            fontWeight: FontWeight.bold,
            fontSize: 22,
          ),
        ),
        centerTitle: true,
      ),
      body: SafeArea(
        child: StreamBuilder<DocumentSnapshot<Map<String, dynamic>>>(
          // Real-time Stream memantau dokumen per tanggal terpilih
          stream:
              _firestore
                  .collection('checkINs')
                  .doc(_currentDocId())
                  .snapshots(),
          builder: (context, snapshot) {
            Map<String, dynamic> data = {};
            if (snapshot.hasData && snapshot.data!.exists) {
              data = snapshot.data!.data() ?? {};
            }

            // Hitung sholat yang sudah dikerjakan harian
            int jumlahSelesai = 0;
            for (var sholat in _daftarSholat) {
              if (data[sholat['key']] == true) {
                jumlahSelesai++;
              }
            }
            double progress = jumlahSelesai / _daftarSholat.length;
            int totalBintangHariIni = data['totalBintang'] ?? 0;

            return Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // --- NAVIGASI TANGGAL ---
                Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 8,
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      IconButton(
                        icon: const Icon(
                          Icons.arrow_back_ios_rounded,
                          color: Color(0xFF558B2F),
                        ),
                        onPressed: () {
                          setState(() {
                            _selectedDate = _selectedDate.subtract(
                              const Duration(days: 1),
                            );
                            _updateDateKey();
                          });
                        },
                      ),
                      Text(
                        DateFormat(
                          'EEEE, d MMMM yyyy',
                          'id_ID',
                        ).format(_selectedDate),
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF33691E),
                        ),
                      ),
                      IconButton(
                        icon: const Icon(
                          Icons.arrow_forward_ios_rounded,
                          color: Color(0xFF558B2F),
                        ),
                        onPressed: () {
                          // Batasi agar tidak bisa memilih hari esok
                          if (_selectedDate.isBefore(
                            DateTime.now().subtract(const Duration(hours: 12)),
                          )) {
                            setState(() {
                              _selectedDate = _selectedDate.add(
                                const Duration(days: 1),
                              );
                              _updateDateKey();
                            });
                          }
                        },
                      ),
                    ],
                  ),
                ),

                // --- PROGRESS BOARD & SKOR BINTANG ---
                Container(
                  margin: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 8,
                  ),
                  padding: const EdgeInsets.all(18),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(24),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.03),
                        blurRadius: 10,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                  child: Row(
                    children: [
                      // Lingkaran Bintang
                      CircleAvatar(
                        radius: 28,
                        backgroundColor: Colors.amber[100],
                        child: const Text('⭐', style: TextStyle(fontSize: 26)),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Bintang Hari Ini: $totalBintangHariIni Poin',
                              style: const TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                                color: Color(0xFFE65100),
                              ),
                            ),
                            const SizedBox(height: 6),
                            ClipRRect(
                              borderRadius: BorderRadius.circular(10),
                              child: LinearProgressIndicator(
                                value: progress,
                                minHeight: 12,
                                backgroundColor: const Color(0xFFF1F8E9),
                                valueColor: const AlwaysStoppedAnimation<Color>(
                                  Color(0xFF8BC34A),
                                ),
                              ),
                            ),
                            const SizedBox(height: 6),
                            Text(
                              '$jumlahSelesai dari 5 sholat dikerjakan',
                              style: const TextStyle(
                                fontSize: 13,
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
                  padding: EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                  child: Text(
                    'Yuk, Lengkapi Sholatmu Hari Ini!',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF33691E),
                    ),
                  ),
                ),

                // --- DAFTAR SHOLAT 5 WAKTU (GRID) ---
                Expanded(
                  child: GridView.builder(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 2,
                          crossAxisSpacing: 14,
                          mainAxisSpacing: 14,
                          childAspectRatio: 0.9,
                        ),
                    itemCount: _daftarSholat.length,
                    itemBuilder: (context, index) {
                      final sholat = _daftarSholat[index];
                      final bool isDone = data[sholat['key']] ?? false;

                      return GestureDetector(
                        onTap: () => _toggleCheckIn(sholat['key'], isDone),
                        child: AnimatedContainer(
                          duration: const Duration(milliseconds: 300),
                          decoration: BoxDecoration(
                            color:
                                isDone ? Colors.white : const Color(0xFFFAFAFA),
                            borderRadius: BorderRadius.circular(24),
                            border: Border.all(
                              color:
                                  isDone
                                      ? const Color(0xFF8BC34A)
                                      : Colors.grey[200]!,
                              width: isDone ? 3 : 1.5,
                            ),
                            boxShadow: [
                              BoxShadow(
                                color:
                                    isDone
                                        ? const Color(
                                          0xFF8BC34A,
                                        ).withOpacity(0.12)
                                        : Colors.black.withOpacity(0.02),
                                blurRadius: 8,
                                offset: const Offset(0, 4),
                              ),
                            ],
                          ),
                          child: Stack(
                            children: [
                              // Icon Hiasan di Belakang Kartu
                              Positioned(
                                right: -10,
                                bottom: -10,
                                child: Icon(
                                  sholat['icon'],
                                  size: 80,
                                  color: sholat['accentColor'].withOpacity(
                                    0.05,
                                  ),
                                ),
                              ),
                              Padding(
                                padding: const EdgeInsets.all(14.0),
                                child: Column(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        Container(
                                          padding: const EdgeInsets.all(8),
                                          decoration: BoxDecoration(
                                            color: sholat['color'],
                                            borderRadius: BorderRadius.circular(
                                              14,
                                            ),
                                          ),
                                          child: Icon(
                                            sholat['icon'],
                                            color: sholat['accentColor'],
                                            size: 24,
                                          ),
                                        ),
                                        Icon(
                                          isDone
                                              ? Icons.check_circle_rounded
                                              : Icons
                                                  .add_circle_outline_rounded,
                                          color:
                                              isDone
                                                  ? const Color(0xFF8BC34A)
                                                  : Colors.grey[400],
                                          size: 28,
                                        ),
                                      ],
                                    ),
                                    Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          sholat['title'],
                                          style: TextStyle(
                                            fontSize: 20,
                                            fontWeight: FontWeight.bold,
                                            color:
                                                isDone
                                                    ? const Color(0xFF33691E)
                                                    : Colors.black87,
                                          ),
                                        ),
                                        const SizedBox(height: 4),
                                        Text(
                                          isDone
                                              ? 'Sudah Sholat'
                                              : 'Belum Check-in',
                                          style: TextStyle(
                                            fontSize: 12,
                                            fontWeight: FontWeight.w600,
                                            color:
                                                isDone
                                                    ? const Color(0xFF558B2F)
                                                    : Colors.grey,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}
