import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:sizer/sizer.dart';

class CartoonListTile extends StatelessWidget {
  final String title;
  final String subtitle;
  final Color bgColor;
  final IconData iconx;

  const CartoonListTile({
    super.key,
    required this.title,
    required this.subtitle,
    required this.bgColor,
    required this.iconx,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(
        bottom: 11.sp,
        left: 13.sp,
        right: 13.sp,
        top: 13.sp,
      ),
      decoration: BoxDecoration(
        color: Colors.black, // Ini adalah warna bayangan/border bawah
        borderRadius: BorderRadius.circular(16),
      ),
      child: Container(
        // Efek offset ke kiri atas untuk membuat bayangan "pop"
        transform: Matrix4.translationValues(-4, -4, 0),
        padding: EdgeInsets.all(14.sp),
        decoration: BoxDecoration(
          color: bgColor,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: Colors.black, width: 3),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              children: [
                Container(
                  height: 50,
                  width: 50,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    shape: BoxShape.circle,
                    border: Border.all(color: Colors.black, width: 2),
                  ),
                  child: Icon(iconx, color: Colors.black, size: 20.sp),
                ),
                Gap(13.sp),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      width: 55.w,
                      child: Text(
                        title,
                        style: GoogleFonts.exo(
                          textStyle: TextStyle(
                            fontSize: 17.sp,
                            color: Colors.black,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                    Container(
                      width: 50.w,
                      child: Text(
                        subtitle,
                        style: GoogleFonts.exo(
                          textStyle: TextStyle(
                            fontSize: 14.sp,
                            color: Colors.black,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
            IconButton(
              onPressed: () {},
              icon: Icon(Icons.play_circle, size: 25.sp, color: Colors.black),
            ),
          ],
        ),
      ),
    );
  }
}
