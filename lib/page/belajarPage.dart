import 'package:flutter/material.dart';
import 'package:sanak_app/page/berandaPageV2.dart';

class BelajarPage extends StatefulWidget {
  const BelajarPage({Key? key, required this.nama, required this.asalsekolah})
    : super(key: key);
  final String nama;
  final String asalsekolah;

  @override
  State<BelajarPage> createState() => _BelajarPageState();
}

class _BelajarPageState extends State<BelajarPage> {
  // Data materi sholat disimpan di dalam State agar bisa dimutasi
  final List<Map<String, dynamic>> _daftarMateri = [
    {
      'id': '1',
      'judul': 'Niat Sholat',
      'status': true,
      'warna': Colors.amber[100],
    },
    {
      'id': '2',
      'judul': 'Takbiratul Ihram',
      'status': true,
      'warna': Colors.green[100],
    },
    {
      'id': '3',
      'judul': 'Membaca Al-Fatihah',
      'status': true,
      'warna': Colors.blue[100],
    },
    {
      'id': '4',
      'judul': 'Ruku\' & Tuma\'ninah',
      'status': false,
      'warna': Colors.orange[100],
    },
    {
      'id': '5',
      'judul': 'I\'tidal',
      'status': false,
      'warna': Colors.purple[100],
    },
    {'id': '6', 'judul': 'Sujud', 'status': false, 'warna': Colors.pink[100]},
    {
      'id': '7',
      'judul': 'Duduk di Antara Dua Sujud',
      'status': false,
      'warna': Colors.teal[100],
    },
    {
      'id': '8',
      'judul': 'Tahiyyat Akhir',
      'status': false,
      'warna': Colors.indigo[100],
    },
    {'id': '9', 'judul': 'Salam', 'status': false, 'warna': Colors.cyan[100]},
  ];

  // Fungsi untuk menghitung jumlah gerakan yang sudah selesai
  int get _jumlahSelesai =>
      _daftarMateri.where((materi) => materi['status'] == true).length;

  // Fungsi untuk mengubah status ketika kartu ditekan
  void _toggleStatus(int index) {
    setState(() {
      _daftarMateri[index]['status'] = !_daftarMateri[index]['status'];
    });
  }

  @override
  Widget build(BuildContext context) {
    double progressValue = _jumlahSelesai / _daftarMateri.length;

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
              child: GridView.builder(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 8,
                ),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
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
                                  ? const Color(0xFF8BC34A).withOpacity(0.1)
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
                        onTap: () => _toggleStatus(index),
                        child: Padding(
                          padding: const EdgeInsets.all(12),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  CircleAvatar(
                                    radius: 14,
                                    backgroundColor: const Color(0xFFF1F8E9),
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
                                height: 70,
                                width: 70,
                                decoration: BoxDecoration(
                                  color: item['warna'],
                                  borderRadius: BorderRadius.circular(16),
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
                                style: const TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 14,
                                  color: Color(0xFF37474F),
                                ),
                                maxLines: 2,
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
