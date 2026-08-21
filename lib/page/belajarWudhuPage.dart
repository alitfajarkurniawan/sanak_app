import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:iconsax_plus/iconsax_plus.dart';
import 'package:sanak_app/functions/updateProgres.dart';
import 'package:sanak_app/widgets/dialogInfo.dart';
import 'package:sizer/sizer.dart';

class BelajarWudhuPage extends StatefulWidget {
  const BelajarWudhuPage({
    Key? key,
    required this.nama,
    required this.asalsekolah,
    required this.idsiswa,
  }) : super(key: key);

  final String nama;
  final String asalsekolah;
  final String idsiswa;

  @override
  State<BelajarWudhuPage> createState() => _BelajarWudhuPageState();
}

class _BelajarWudhuPageState extends State<BelajarWudhuPage> {
  final PageController _pageController = PageController();
  int _currentPage = 0;

  // Data Langkah Wudhu
  final List<Map<String, String>> _wudhuSteps = [
    {
      'title': 'Membaca Basmalah & Cuci Tangan',
      'desc':
          'Baca Bismillah, lalu cuci kedua telapak tangan hingga bersih 3 kali.',
      'image':
          'https://firebasestorage.googleapis.com/v0/b/sanak-app.firebasestorage.app/o/materiwudhuk%2Ftangan.png?alt=media&token=821e779c-84cd-4a02-9349-8e878c0daf45',
    },
    {
      'title': 'Berkumur-kumur',
      'desc': 'Bersihkan mulut dengan berkumur-kumur sebanyak 3 kali.',
      'image':
          'https://firebasestorage.googleapis.com/v0/b/sanak-app.firebasestorage.app/o/materiwudhuk%2Fkumur.png?alt=media&token=26f4cb0b-5929-4eef-918b-c1d6408b5dce',
    },
    {
      'title': 'Membersihkan Hidung',
      'desc': 'Hirup sedikit air ke hidung lalu hembuskan keluar 3 kali.',
      'image':
          'https://firebasestorage.googleapis.com/v0/b/sanak-app.firebasestorage.app/o/materiwudhuk%2Fhidung.png?alt=media&token=3a5ec603-762e-4170-94ba-d37ac153f5c7',
    },
    {
      'title': 'Membasuh Wajah',
      'desc': 'Basuh seluruh permukaan wajah 3 kali sambil membaca niat wudhu.',
      'image':
          'https://firebasestorage.googleapis.com/v0/b/sanak-app.firebasestorage.app/o/materiwudhuk%2Fwajah.png?alt=media&token=309e47fe-22bf-46cc-b70f-af22eec40337',
    },
    {
      'title': 'Membasuh Lengan',
      'desc':
          'Basuh tangan kanan lalu kiri dari ujung jari hingga siku 3 kali.',
      'image':
          'https://firebasestorage.googleapis.com/v0/b/sanak-app.firebasestorage.app/o/materiwudhuk%2Flengan.png?alt=media&token=5ff95756-045f-4c0e-a243-1963d9ce4358',
    },
    {
      'title': 'Mengusap Kepala',
      'desc': 'Usap sebagian atau seluruh kepala dengan air 3 kali.',
      'image':
          'https://firebasestorage.googleapis.com/v0/b/sanak-app.firebasestorage.app/o/materiwudhuk%2Fkepala.png?alt=media&token=424208fa-a494-4631-b866-f11b1f58effd',
    },
    {
      'title': 'Membersihkan Telinga',
      'desc': 'Usap kedua telinga luar dan dalam secara bersamaan 3 kali.',
      'image':
          'https://firebasestorage.googleapis.com/v0/b/sanak-app.firebasestorage.app/o/materiwudhuk%2Ftelinga.png?alt=media&token=4eb718dc-13ac-4f3c-97b4-a8c749a2daca',
    },
    {
      'title': 'Membasuh Kaki',
      'desc':
          'Basuh kaki kanan lalu kiri dari mata kaki hingga sela jari 3 kali.',
      'image':
          'https://firebasestorage.googleapis.com/v0/b/sanak-app.firebasestorage.app/o/materiwudhuk%2Fkaki.png?alt=media&token=0aecd373-3ace-4ebf-a2ea-c1f8841907fe',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFE0F7FA), // Warna latar biru muda segar
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: Icon(
            Icons.arrow_back_ios_rounded,
            color: Color(0xFF006064),
            size: 20.sp,
          ),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          'Belajar Wudhu',
          style: TextStyle(
            color: Color(0xFF006064),
            fontWeight: FontWeight.bold,
            fontSize: 19.sp,
          ),
        ),
        centerTitle: true,
      ),
      body: SafeArea(
        child: Column(
          children: [
            // const SizedBox(height: 10),
            Gap(11.sp),
            // Indikator Kemajuan / Step Tracker
            _buildStepIndicator(),
            Gap(16.sp),
            // Konten Utama (Card Slide)
            Expanded(
              child: PageView.builder(
                controller: _pageController,
                onPageChanged: (index) {
                  setState(() {
                    _currentPage = index;
                  });
                },
                itemCount: _wudhuSteps.length,
                itemBuilder: (context, index) {
                  return _buildStepCard(_wudhuSteps[index]);
                },
              ),
            ),
            // Tombol Navigasi Bawah
            _buildBottomNavigation(),
            Gap(14.sp),
          ],
        ),
      ),
    );
  }

  // Widget Indikator Langkah
  Widget _buildStepIndicator() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(_wudhuSteps.length, (index) {
        return AnimatedContainer(
          duration: const Duration(milliseconds: 300),
          margin: const EdgeInsets.symmetric(horizontal: 4),
          width: _currentPage == index ? 24 : 10,
          height: 10,
          decoration: BoxDecoration(
            color:
                _currentPage == index
                    ? const Color(0xFFFFB74D)
                    : Colors.grey[300],
            borderRadius: BorderRadius.circular(5),
          ),
        );
      }),
    );
  }

  // Widget Kartu Langkah
  Widget _buildStepCard(Map<String, String> stepData) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 24, vertical: 10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(30),
        boxShadow: [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 15,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Padding(
        padding: EdgeInsets.all(19.sp),
        child: Column(
          children: [
            // Gambar Ilustrasi
            Expanded(
              child: ClipRRect(
                borderRadius: BorderRadius.circular(20.sp),
                child: Container(
                  // margin: EdgeInsets.all(10.sp),
                  // padding: EdgeInsets.all(10.sp),
                  decoration: BoxDecoration(
                    color: Colors.blue[50],
                    borderRadius: BorderRadius.circular(15.sp),
                  ),
                  child: Image.network(
                    loadingBuilder: (
                      BuildContext context,
                      Widget child,
                      ImageChunkEvent? loadingProgress,
                    ) {
                      if (loadingProgress == null) return child;
                      return Center(
                        child: CircularProgressIndicator(
                          value:
                              loadingProgress.expectedTotalBytes != null
                                  ? loadingProgress.cumulativeBytesLoaded /
                                      loadingProgress.expectedTotalBytes!
                                  : null,
                        ),
                      );
                    },
                    stepData['image']!,
                    fit: BoxFit.contain,
                    // Placeholder jika gambar belum dimasukkan
                    errorBuilder:
                        (context, error, stackTrace) => Container(
                          color: const Color(0xFFB2EBF2),
                          child: Center(
                            child: Icon(
                              Icons.image,
                              size: 80.sp,
                              color: Color(0xFF00838F),
                            ),
                          ),
                        ),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 15),
            // Judul Langkah
            Text(
              stepData['title']!,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 18.sp,
                fontWeight: FontWeight.bold,
                color: Color(0xFF006064),
              ),
            ),
            Gap(11.sp),
            // Deskripsi Langkah
            Text(
              stepData['desc']!,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 16.sp,
                color: Colors.black26,
                height: 1.4,
              ),
            ),
            Gap(8.sp),
            // Tombol Audio Suara
            // ElevatedButton.icon(
            //   onPressed: () {
            //     // TODO: Tambahkan fungsi pemutar audio (misal: plugin audioplayers)
            //   },
            //   icon: const Icon(Icons.volume_up_rounded, color: Colors.white),
            //   label: const Text(
            //     'Dengarkan',
            //     style: TextStyle(fontWeight: FontWeight.bold),
            //   ),
            //   style: ElevatedButton.styleFrom(
            //     backgroundColor: const Color(0xFF26A69A),
            //     shape: RoundedRectangleBorder(
            //       borderRadius: BorderRadius.circular(20),
            //     ),
            //   ),
            // ),
          ],
        ),
      ),
    );
  }

  // Widget Navigasi Bawah (Sebelumnya / Lanjut)
  Widget _buildBottomNavigation() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          // Tombol Kembali
          _currentPage > 0
              ? ElevatedButton(
                onPressed: () {
                  _pageController.previousPage(
                    duration: const Duration(milliseconds: 300),
                    curve: Curves.easeInOut,
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.white,
                  side: const BorderSide(color: Color(0xFF006064), width: 2),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(15),
                  ),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 20,
                    vertical: 12,
                  ),
                ),
                child: Text(
                  'Sebelumnya',
                  style: TextStyle(
                    color: Color(0xFF006064),
                    fontWeight: FontWeight.bold,
                    fontSize: 16.sp,
                  ),
                ),
              )
              : const SizedBox.shrink(),

          // Tombol Selanjutnya / Selesai
          ElevatedButton(
            onPressed: () {
              if (_currentPage < _wudhuSteps.length - 1) {
                _pageController.nextPage(
                  duration: const Duration(milliseconds: 300),
                  curve: Curves.easeInOut,
                );
              } else {
                // Selesai -> Kembali ke menu utama atau tampilkan pop-up selamat
                updateProgress(
                  docId: widget.idsiswa,
                  fieldName: "progres_wudhuk",
                  value: 1,
                ).then((value) {
                  dialogInfo(
                    context,
                    IconsaxPlusBold.copy_success,
                    "Progress Belajar Kamu Tersimpan!",
                    () {},
                    Colors.green,
                  );
                });
              }
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFFFF9800), // Warna oranye mencolok
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(15),
              ),
              padding: const EdgeInsets.symmetric(horizontal: 25, vertical: 12),
            ),
            child: Text(
              _currentPage == _wudhuSteps.length - 1
                  ? 'Selesai! 🎉'
                  : 'Lanjut ➔',
              style: TextStyle(
                fontSize: 16.sp,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
