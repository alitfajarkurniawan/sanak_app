import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:sizer/sizer.dart';

class Rukuncard extends StatelessWidget {
  const Rukuncard({
    super.key,
    required this.imgpath,
    required this.ket1,
    required this.ket2,
  });
  final String imgpath;
  final String ket1;
  final String ket2;
  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.all(10.sp),

      child: Card(
        elevation: 8.sp,
        child: Column(
          children: [
            Container(
              margin: EdgeInsets.all(7.sp),
              child: Image.asset(imgpath, height: 7.h),
            ),
            Text(
              ket1,
              style: GoogleFonts.comicNeue(
                textStyle: TextStyle(
                  fontSize: 15.sp,
                  color: Colors.black,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            Text(
              ket2,
              style: GoogleFonts.comicNeue(
                textStyle: TextStyle(
                  fontSize: 15.sp,
                  color: Colors.black,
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
