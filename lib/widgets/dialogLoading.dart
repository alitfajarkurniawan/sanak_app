import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';
import 'package:sizer/sizer.dart';

// CollectionReference doc =
//     FirebaseFirestore.instance.collection('cuti/cuti/jenis_cuti');

Future<void> dialogLoading(BuildContext context) async {
  await showDialog(
    context: context,
    barrierDismissible: false, // Prevents closing on outside tap
    builder: (BuildContext context) {
      return AlertDialog(
        backgroundColor: Colors.transparent,
        // title: const Text("Compulsory Action"),
        content: Container(
          // color: Colors.transparent,
          height: 50.h,
          width: 2.w,
          alignment: Alignment.center,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              LoadingAnimationWidget.staggeredDotsWave(
                color: Colors.deepOrangeAccent,
                size: 30.sp,
              ),
              SizedBox(height: 2.h),
              Text(
                "Tunggu sebentar yaa...",
                style: GoogleFonts.comicNeue(
                  textStyle: TextStyle(
                    fontSize: 16.sp,
                    color: Colors.deepOrangeAccent,
                    // fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),
        ),
      );
    },
  );
}
