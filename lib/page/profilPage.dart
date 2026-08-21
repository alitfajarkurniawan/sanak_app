import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:iconsax_plus/iconsax_plus.dart';
import 'package:sanak_app/functions/updateLinkPP.dart';
import 'package:sanak_app/page/cekLoginPage.dart';
import 'package:sanak_app/widgets/dialogInfo.dart';
import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';
import 'package:image_picker/image_picker.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:sizer/sizer.dart';

/// Halaman profil pengguna anak untuk game edukatif belajar sholat.
/// Jika [childId] diisi, halaman akan memuat data yang sudah ada (mode edit).
/// Jika kosong, halaman akan membuat profil baru (mode tambah).
class ProfilPage extends StatefulWidget {
  final String? childId;

  const ProfilPage({super.key, this.childId});

  @override
  State<ProfilPage> createState() => _ProfilPageState();
}

class _ProfilPageState extends State<ProfilPage> {
  final _formKey = GlobalKey<FormState>();

  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _schoolController = TextEditingController();
  final TextEditingController _umurctr = TextEditingController();
  final TextEditingController _ctridortu = TextEditingController();

  final List<int> _ageOptions = List.generate(7, (i) => i + 4); // 4-10 tahun
  int _selectedAge = 6;
  bool _isLoading = false;
  bool _isFetching = false;
  String? _avatarBase64;
  String iddoc = "";
  int? _highestScore;
  int? _jumlahPercobaan;
  bool _isLoadingScore = false;
  int? _highestScorePuzzle;
  int? _jumlahPercobaanPuzzle;
  int? _levelTertinggiPuzzle;
  bool _isLoadingScorePuzzle = false;
  final ImagePicker _picker = ImagePicker();
  String _avatarUrl =
      'https://firebasestorage.googleapis.com/v0/b/sanak-app.firebasestorage.app/o/1.png?alt=media&token=795123f6-f908-4e5b-872a-d677076093ea';

  // Palet warna kartun
  static const _bgSky = Color(0xFFE6F1FB);
  static const _avatarYellow = Color(0xFFFAC775);
  static const _avatarIcon = Color(0xFF633806);
  static const _cameraBlue = Color(0xFF378ADD);
  static const _labelName = Color(0xFF993C1D);
  static const _labelAge = Color(0xFF3B6D11);
  static const _labelSchool = Color(0xFF534AB7);
  static const _starBg = Color(0xFFFAEEDA);
  static const _starBorder = Color(0xFFEF9F27);
  static const _levelBg = Color(0xFFEAF3DE);
  static const _levelBorder = Color(0xFF97C459);
  static const _buttonColor = Color(0xFFD85A30);

  @override
  void initState() {
    super.initState();
    if (widget.childId != null) {}
    getPref();
  }

  Future<void> _fetchHighestScore() async {
    setState(() => _isLoadingScore = true);
    final query = FirebaseFirestore.instance
        .collection('score_tebak_gerakan')
        .where('id_siswa', isEqualTo: iddoc);

    final snapshot =
        await query.orderBy('score', descending: true).limit(1).get();
    final countSnapshot = await query.count().get();
    if (!mounted) return;
    setState(() {
      _highestScore =
          snapshot.docs.isNotEmpty
              ? (snapshot.docs.first.get('score') as num).toInt()
              : 0;
      _jumlahPercobaan = countSnapshot.count ?? 0;
      _isLoadingScore = false;
    });
  }

  Future<void> _fetchHighestScorePuzzle() async {
    setState(() => _isLoadingScorePuzzle = true);
    final query = FirebaseFirestore.instance
        .collection('score_puzzles')
        .where('idsiswa', isEqualTo: iddoc);

    final snapshot =
        await query.orderBy('nilai_score', descending: true).limit(1).get();
    final countSnapshot = await query.count().get();
    if (!mounted) return;
    setState(() {
      _highestScorePuzzle =
          snapshot.docs.isNotEmpty
              ? (snapshot.docs.first.get('nilai_score') as num).toInt()
              : 0;
      _levelTertinggiPuzzle =
          snapshot.docs.isNotEmpty
              ? (snapshot.docs.first.get('level_terakhir_berhasil_selesai')
                      as num)
                  .toInt()
              : 0;
      _jumlahPercobaanPuzzle = countSnapshot.count ?? 0;
      _isLoadingScorePuzzle = false;
    });
  }

  void _showSnackBar(String message) {
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text(message)));
  }

  @override
  void dispose() {
    _nameController.dispose();
    _schoolController.dispose();
    super.dispose();
  }

  void getPref() async {
    // loading();
    final prefs = await SharedPreferences.getInstance();
    final String? xnama = prefs.getString('nama');
    final String? xumur = prefs.getString('umur');
    final String? xsekolah = prefs.getString('sekolah');
    final String? xurlavatr = prefs.getString('avatarUrl');
    final String? xurlavatarBase64 = prefs.getString('urlavatar_base64');
    final String? xgender = prefs.getString('gender');
    final String? xidOrtu = prefs.getString('idOrtu');
    final String? xiddoc = prefs.getString('iddoc');
    setState(() {
      // uid = xuid.toString();
      _nameController.text = xnama.toString();
      _umurctr.text = xumur.toString();
      _schoolController.text = xsekolah.toString();
      _ctridortu.text = xidOrtu.toString();
      _avatarBase64 = xurlavatarBase64;
      _avatarUrl =
          xurlavatr ??
          "https://firebasestorage.googleapis.com/v0/b/sanak-app.firebasestorage.app/o/1.png?alt=media&token=795123f6-f908-4e5b-872a-d677076093ea";
      iddoc = xiddoc ?? "";
      // print(iddoc);
    });
    _fetchHighestScore();
    _fetchHighestScorePuzzle();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Profil Sahabat SANAK',
          style: GoogleFonts.baloo2(
            fontSize: 18.sp,
            fontWeight: FontWeight.w900,
            color: Color(0xFF0C447C),
          ),
        ),
        centerTitle: true,
        backgroundColor: _bgSky,
        elevation: 0,
      ),
      backgroundColor: _bgSky,
      body: SafeArea(
        child:
            _isFetching
                ? const Center(child: CircularProgressIndicator())
                : SingleChildScrollView(
                  padding: const EdgeInsets.fromLTRB(20, 24, 20, 32),
                  child: Stack(
                    children: [
                      // Dekorasi bintang & awan di background
                      const Positioned(
                        top: 0,
                        left: 4,
                        child: Icon(Icons.star, size: 16, color: _starBorder),
                      ),
                      const Positioned(
                        top: 20,
                        right: 8,
                        child: Icon(Icons.star, size: 10, color: _starBorder),
                      ),
                      const Positioned(
                        bottom: 12,
                        left: 8,
                        child: Icon(
                          Icons.cloud,
                          size: 26,
                          color: Color(0xFFB5D4F4),
                        ),
                      ),
                      const Positioned(
                        bottom: 60,
                        right: 4,
                        child: Icon(
                          Icons.nightlight_round,
                          size: 20,
                          color: _starBorder,
                        ),
                      ),

                      Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          Text(
                            'Yuk isi datamu dulu, ya!',
                            textAlign: TextAlign.center,
                            style: GoogleFonts.ubuntu(
                              fontSize: 15.sp,
                              // fontWeight: FontWeight.w900,
                              color: Color(0xFF0C447C),
                            ),
                          ),
                          const SizedBox(height: 20),

                          _buildAvatar(),
                          const SizedBox(height: 20),

                          _buildFormCard(),
                          const SizedBox(height: 18),

                          _buildStatsRow(),
                          const SizedBox(height: 20),

                          // _buildSaveButton(),
                        ],
                      ),
                    ],
                  ),
                ),
      ),
    );
  }

  Widget _buildAvatar() {
    return Column(
      children: [
        Stack(
          children: [
            GestureDetector(
              onTap: _pickImage,
              child: Container(
                width: 110,
                height: 110,
                decoration: BoxDecoration(
                  color: _avatarYellow,
                  shape: BoxShape.circle,
                  border: Border.all(color: Colors.white, width: 5),
                ),
                child: ClipOval(
                  child:
                      _avatarUrl != null
                          ? Image.network(
                            _avatarUrl!,
                            fit: BoxFit.cover,
                            width: 110,
                            height: 110,
                          )
                          : (_avatarBase64 != null
                              ? Image.memory(
                                base64Decode(_avatarBase64!),
                                fit: BoxFit.cover,
                                width: 110,
                                height: 110,
                              )
                              : const Icon(
                                Icons.sentiment_satisfied_alt_rounded,
                                size: 56,
                                color: _avatarIcon,
                              )),
                ),
              ),
            ),
            Positioned(
              bottom: 0,
              right: 0,
              child: Container(
                width: 36,
                height: 36,
                decoration: BoxDecoration(
                  color: _cameraBlue,
                  shape: BoxShape.circle,
                  border: Border.all(color: _bgSky, width: 3),
                ),
                child: const Icon(
                  Icons.camera_alt,
                  size: 17,
                  color: Colors.white,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 8),
        const Text(
          'Ketuk foto untuk ganti, ya!',
          style: TextStyle(fontSize: 12, color: Color(0xFF185FA5)),
        ),
      ],
    );
  }

  Future<void> _pickImage() async {
    try {
      setState(() => _isLoading = true);
      final XFile? picked = await _picker.pickImage(
        source: ImageSource.gallery,
        maxWidth: 800,
        imageQuality: 70,
      );
      if (picked == null) return;

      final bytes = await picked.readAsBytes();
      final base64Str = base64Encode(bytes);
      // upload to Firebase Storage
      try {
        final String idPart =
            (widget.childId?.isNotEmpty == true)
                ? widget.childId!
                : (_ctridortu.text.isNotEmpty
                    ? _ctridortu.text
                    : DateTime.now().millisecondsSinceEpoch.toString());
        final String filename =
            'fotoprofil/${idPart}_${DateTime.now().millisecondsSinceEpoch}.jpg';
        final ref = FirebaseStorage.instance.ref().child(filename);
        final uploadTask = await ref.putData(bytes);
        final downloadUrl = await uploadTask.ref.getDownloadURL();

        final prefs = await SharedPreferences.getInstance();
        await prefs.setString('urlavatar', downloadUrl);
        await prefs.setString('urlavatar_base64', base64Str);

        setState(() {
          _avatarBase64 = base64Str;
          _avatarUrl = downloadUrl;
          _isLoading = false;
        });
        _showSnackBar('Foto profil berhasil diunggah');
        updateLinkPP(iddoc, downloadUrl, context);
      } catch (e) {
        setState(() => _isLoading = false);
        _showSnackBar('Gagal mengunggah ke Firebase: $e');
      }
    } catch (e) {
      setState(() => _isLoading = false);
      _showSnackBar('Gagal memilih foto: $e');
    }
  }

  Widget _buildFormCard() {
    return Container(
      padding: const EdgeInsets.fromLTRB(18, 18, 18, 20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Form(
        key: _formKey,
        child: Column(
          children: [
            _buildLabeledField(
              icon: Icons.person,
              label: 'Namaku',
              color: _labelName,
              child: TextFormField(
                controller: _nameController,
                decoration: _cartoonInputDecoration(''),
                validator:
                    (value) =>
                        value == null || value.trim().isEmpty
                            ? 'Nama wajib diisi'
                            : null,
              ),
            ),
            Gap(15.sp),
            _buildLabeledField(
              icon: Icons.cake,
              label: 'Umurku',
              color: _labelAge,
              child: DropdownButtonFormField<int>(
                // initialValue: _selectedAge,
                value: int.parse(
                  _umurctr.text.isNotEmpty ? _umurctr.text : '6',
                ),
                decoration: _cartoonInputDecoration(null),
                items:
                    _ageOptions
                        .map(
                          (age) => DropdownMenuItem(
                            value: age,
                            child: Text('$age tahun'),
                          ),
                        )
                        .toList(),
                onChanged: (value) {
                  if (value != null) setState(() => _selectedAge = value);
                },
              ),
            ),
            // const SizedBox(height: 14),
            Gap(15.sp),
            _buildLabeledField(
              icon: Icons.school,
              label: 'Sekolahku',
              color: _labelSchool,
              child: TextFormField(
                controller: _schoolController,
                decoration: _cartoonInputDecoration(''),
                validator:
                    (value) =>
                        value == null || value.trim().isEmpty
                            ? 'Nama sekolah wajib diisi'
                            : null,
              ),
            ),
            Gap(15.sp),
            _buildLabeledField(
              icon: Icons.school,
              label: 'ID Orang Tua',
              color: _labelSchool,
              child: TextFormField(
                controller: _ctridortu,
                decoration: _cartoonInputDecoration(''),
                validator:
                    (value) =>
                        value == null || value.trim().isEmpty ? '' : null,
              ),
            ),
            Gap(15.sp),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.blueAccent,
              ),
              onPressed: () {
                dialogInfo(
                  context,
                  IconsaxPlusBold.message_question,
                  "Log Out Akan Mengakibatkan Progres Anda Terhapus, Tetap Keluar?",
                  () async {
                    SharedPreferences preferences =
                        await SharedPreferences.getInstance();
                    await preferences.clear();

                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(builder: (context) => CekLoginPage()),
                    );
                  },
                  Colors.orangeAccent,
                );
              },
              child: Text(
                "Log Out",
                style: GoogleFonts.ubuntu(
                  textStyle: TextStyle(
                    fontSize: 13.sp,
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildLabeledField({
    required IconData icon,
    required String label,
    required Color color,
    required Widget child,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Icon(icon, size: 17, color: color),
            const SizedBox(width: 6),
            Text(
              label,
              style: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w600,
                color: color,
              ),
            ),
          ],
        ),
        const SizedBox(height: 6),
        child,
      ],
    );
  }

  InputDecoration _cartoonInputDecoration(String? hint) {
    return InputDecoration(
      hintText: hint,
      filled: true,
      fillColor: const Color(0xFFF7F7F5),
      contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: BorderSide.none,
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: BorderSide.none,
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: const BorderSide(color: _cameraBlue, width: 1.5),
      ),
    );
  }

  Widget _buildStatsRow() {
    return Row(
      children: [
        Expanded(
          child: _buildStatCard(
            icon: Icons.star_rounded,
            iconColor: const Color(0xFFBA7517),
            bgColor: _starBg,
            borderColor: _starBorder,
            value: _isLoadingScore ? '...' : '${_highestScore ?? 0}',
            label: 'Skor Tebak Gerakan',
            labe2: 'dengan $_jumlahPercobaan percobaan',
          ),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: _buildStatCard(
            icon: Icons.emoji_events_rounded,
            iconColor: _labelAge,
            bgColor: _levelBg,
            borderColor: _levelBorder,
            value:
                _isLoadingScorePuzzle ? '...' : '${_highestScorePuzzle ?? 0}',
            label: 'Skor Tertinggi Susun Puzzle',
            labe2: 'dengan $_jumlahPercobaanPuzzle percobaan',
            labe3: 'Level Tertinggi $_levelTertinggiPuzzle',
          ),
        ),
      ],
    );
  }

  Widget _buildStatCard({
    required IconData icon,
    required Color iconColor,
    required Color bgColor,
    required Color borderColor,
    required String value,
    required String label,
    required String labe2,
    String? labe3,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 12),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: borderColor, width: 2),
      ),
      child: Column(
        children: [
          Icon(icon, size: 22, color: iconColor),
          const SizedBox(height: 4),
          Text(
            value,
            style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
          ),
          Text(label, style: TextStyle(fontSize: 11, color: iconColor)),
          Text(labe2, style: TextStyle(fontSize: 11, color: iconColor)),
          if (labe3 != null)
            Text(labe3, style: TextStyle(fontSize: 11, color: iconColor)),
        ],
      ),
    );
  }

  // Widget _buildSaveButton() {
  //   return SizedBox(
  //     height: 52,
  //     child: ElevatedButton(
  //       onPressed: _isLoading ? null : _saveProfile,
  //       style: ElevatedButton.styleFrom(
  //         backgroundColor: _buttonColor,
  //         foregroundColor: Colors.white,
  //         shape: RoundedRectangleBorder(
  //           borderRadius: BorderRadius.circular(18),
  //         ),
  //         elevation: 0,
  //       ),
  //       child:
  //           _isLoading
  //               ? const SizedBox(
  //                 width: 22,
  //                 height: 22,
  //                 child: CircularProgressIndicator(
  //                   color: Colors.white,
  //                   strokeWidth: 2.5,
  //                 ),
  //               )
  //               : const Row(
  //                 mainAxisAlignment: MainAxisAlignment.center,
  //                 children: [
  //                   Icon(Icons.check_circle, size: 20),
  //                   SizedBox(width: 8),
  //                   Text(
  //                     'Simpan profilku!',
  //                     style: TextStyle(
  //                       fontSize: 16,
  //                       fontWeight: FontWeight.w600,
  //                     ),
  //                   ),
  //                 ],
  //               ),
  //     ),
  //   );
  // }
}
