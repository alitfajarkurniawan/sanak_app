import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:google_fonts/google_fonts.dart';

import 'package:sizer/sizer.dart';

// CollectionReference doc =
//     FirebaseFirestore.instance.collection('cuti/cuti/jenis_cuti');

Future<void> dialogBenarSalah(
  BuildContext context,
  String benarsalah,
  String messg,
) async {
  await showDialog(
    context: context,
    barrierDismissible: false, // Prevents closing on outside tap
    builder: (BuildContext context) {
      // Future.delayed(const Duration(seconds: 1), () {
      //   Navigator.of(context).pop(); // Menutup dialog
      // });

      return AlertDialog(
        actions: [],
        backgroundColor: Colors.transparent,
        // title: const Text("Compulsory Action"),
        content: Container(
          decoration: BoxDecoration(
            // color: Colors.amber,
            image: DecorationImage(
              image:
                  benarsalah == "benar"
                      ? AssetImage("assets/png/pilihanbenar.png")
                      : AssetImage("assets/png/pilihansalah.png"),
              fit: BoxFit.contain,
            ),
          ),
          // color: Colors.transparent,
          height: 80.h,
          width: 50.w,
          alignment: Alignment.center,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // benarsalah == "benar"
              //     ? Image.asset("assets/png/pilihanbenar.png", height: 40.h)
              //     : Image.asset("assets/png/pilihansalah.png"),
              // benarsalah == "benar"
              //     ? Icon(
              //       Icons.emoji_emotions_outlined,
              //       color: Colors.green,
              //       size: 30.sp,
              //     )
              //     : Icon(
              //       Icons.emoji_people_sharp,
              //       color: Colors.redAccent,
              //       size: 30.sp,
              //     ),
              // Container(
              //   margin: EdgeInsets.symmetric(vertical: 2.h),
              //   child: Text(
              //     benarsalah == "benar" ? "Jawaban Kamu Benar!" : messg,
              //     style: GoogleFonts.comicNeue(
              //       textStyle: TextStyle(
              //         fontSize: 16.sp,
              //         color:
              //             benarsalah == "benar"
              //                 ? Colors.green
              //                 : Colors.redAccent,
              //         // fontWeight: FontWeight.bold,
              //       ),
              //     ),
              //   ),
              // ),
              Gap(20.h),
              // TextButton(
              //   onPressed: () {},
              //   child: Text(
              //     ">>>",
              //     style: GoogleFonts.exo(
              //       textStyle: TextStyle(
              //         fontSize: 20.sp,
              //         color: Colors.blue,
              //         fontWeight: FontWeight.bold,
              //       ),
              //     ),
              //   ),
              // ),
              ElevatedButton(
                onPressed: () {
                  Navigator.of(context).pop(benarsalah);
                },
                child: Text(
                  'Lanjut Permainan!',
                  style: GoogleFonts.exo(
                    textStyle: TextStyle(
                      fontSize: 15.sp,
                      color: Colors.blue,
                      fontWeight: FontWeight.bold,
                    ),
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
