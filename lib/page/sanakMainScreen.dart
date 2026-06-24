import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:sanak_app/page/berandaPage.dart';
import 'package:sanak_app/page/berandaPageV2.dart';
import 'package:sanak_app/page/sholatPage.dart';
import 'package:sizer/sizer.dart';

// void main() => runApp(MaterialApp(home: SanakMainScreen()));

class SanakMainScreen extends StatefulWidget {
  final String nama;
  const SanakMainScreen({super.key, required this.nama});
  @override
  _SanakMainScreenState createState() => _SanakMainScreenState();
}

class _SanakMainScreenState extends State<SanakMainScreen> {
  int _selectedIndex = 0;

  // List halaman aplikasi

  @override
  Widget build(BuildContext context) {
    final List<Widget> _pages = [
      BerandaPageV2(nama: widget.nama.toString()),
      // SholatPage(),
      Center(child: Text("Halaman Ujian")),
      Center(child: Text("Halaman Profil")),
    ];
    return Scaffold(
      backgroundColor: Colors.white, // Warna background aplikasi
      body: _pages[_selectedIndex],
      bottomNavigationBar: _buildCartoonBottomBar(),
    );
  }

  Widget _buildCartoonBottomBar() {
    return SafeArea(
      child: Container(
        padding: EdgeInsets.only(bottom: 20, left: 20, right: 20, top: 10),
        child: Container(
          height: 80,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(40),
            // Shadow tebal khas gaya kartun/sticker
            boxShadow: [
              BoxShadow(
                color: Colors.black12,
                blurRadius: 10,
                offset: Offset(0, 5),
              ),
            ],
            // border: Border.all(color: Colors.teal.withOpacity(0.2), width: 2),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _navItem("assets/png/home.png", "Belajar", 0),
              _navItem("assets/png/progres.png", "Sholat", 1),
              _navItem("assets/png/ujian.png", "Game", 2),
              _navItem("assets/png/profil.png", "Profil", 3),
            ],
          ),
        ),
      ),
    );
  }

  Widget _navItem(String assetimage, String label, int index) {
    bool isSelected = _selectedIndex == index;
    return GestureDetector(
      onTap: () => setState(() => _selectedIndex = index),
      child: AnimatedContainer(
        width: 17.w,
        // height: 10.h,
        duration: Duration(milliseconds: 300),
        // padding: EdgeInsets.all(12.sp),
        decoration: BoxDecoration(
          color: isSelected ? Colors.blueGrey : Colors.transparent,
          borderRadius: BorderRadius.circular(25),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Container(
              // color: Colors.amberAccent,
              // padding: EdgeInsets.all(10.sp),
              // height: 6.h,
              width: 8.w,
              child: Image.asset(assetimage),
            ),
            Text(
              label,
              style: GoogleFonts.ubuntu(
                textStyle: TextStyle(
                  fontSize: 13.sp,
                  color: isSelected ? Colors.white : Colors.black,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
