import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:ndialog/ndialog.dart';
import 'package:sizer/sizer.dart';

void dialogInfo(
  BuildContext context,
  IconData icn,
  String title,
  Function func,
  Color coloricon,
) {
  Dialog(
    child: Container(
      height: 40.h,
      padding: EdgeInsets.all(14.sp),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Icon(icn, size: 23.sp, color: coloricon),
          Gap(14.sp),
          Text(
            title,
            style: GoogleFonts.poppins(fontSize: 12.sp, color: Colors.black),
          ),
          Gap(11.sp),
          ElevatedButton(
            onPressed: () {
              func();
              Navigator.pop(context);
            },
            child: Text(
              "OK",
              style: GoogleFonts.poppins(fontSize: 13.sp, color: Colors.black),
            ),
          ),
        ],
      ),
    ),
  ).show(context);
}
