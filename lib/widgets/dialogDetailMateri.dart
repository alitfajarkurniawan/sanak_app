import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';
import 'package:lottie/lottie.dart';
import 'package:ndialog/ndialog.dart';
import 'package:sanak_app/functions/megsnackbar.dart';
import 'package:sanak_app/functions/simpanScoreTebakGerakan.dart';
import 'package:sanak_app/page/listGamePage.dart';
import 'package:sanak_app/widgets/dialogInfo.dart';
import 'package:sanak_app/widgets/dialogLoading.dart';
import 'package:sizer/sizer.dart';

void dialogInfoAkhir(
  BuildContext context,
  Function func,
  String asalSekolah,
  String idSiswa,
  String namaSiswa,
  int score,
) {
  // func();
  showDialog(
    context: context,
    barrierDismissible: false,
    builder: (context) {
      return Dialog(
        backgroundColor: Colors.transparent,
        child: Container(
          decoration: BoxDecoration(
            color: Colors.amber[300],
            borderRadius: BorderRadius.all(Radius.circular(20.sp)),
          ),
          height: 70.h,
          width: 60.w,
          padding: EdgeInsets.all(14.sp),
          child: Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.all(Radius.circular(20.sp)),
              color: Colors.white,
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Container(
                  height: 25.h,
                  width: 25.w,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.all(Radius.circular(10.sp)),
                  ),
                  child: Lottie.asset("assets/lotti/frwrk.json"),
                ),
                Text(
                  "Kamu Hebat!!!",
                  style: GoogleFonts.happyMonkey(
                    fontSize: 21.sp,
                    color: Colors.deepOrangeAccent,
                  ),
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      "Kamu Mendapatkan ",
                      style: GoogleFonts.happyMonkey(
                        fontSize: 18.sp,
                        color: Colors.orangeAccent,
                      ),
                    ),

                    Image.asset(
                      "assets/png/star.png",
                      // width: 1.w,
                      height: 5.h,
                    ),
                    Text(
                      "10 Bintang",
                      style: GoogleFonts.happyMonkey(
                        fontSize: 18.sp,
                        color: Colors.orangeAccent,
                      ),
                    ),
                  ],
                ),

                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    ElevatedButton(
                      onPressed: () async {
                        func();
                        dialogLoading(context);
                        simpanScoreTebakGerakan(
                          context,
                          asalSekolah,
                          idSiswa,
                          namaSiswa,
                          score,
                        ).then((value) async {
                          Navigator.pop(context);
                          showTopSnackBar(context, "Skor Tersimpan", () {
                            Navigator.pushReplacement(
                              context,
                              MaterialPageRoute(
                                builder:
                                    (context) => ListGamePage(
                                      nama: namaSiswa,
                                      asalsekolah: asalSekolah,
                                      idsiswa: idSiswa,
                                    ),
                              ),
                            );
                          });

                          // dialogInfo(
                          //   context,
                          //   Icons.emoji_emotions,
                          //   "Skor Kamu Sudah Tersimpan",
                          //   () {
                          //     Navigator.push(
                          //       context,
                          //       MaterialPageRoute(
                          //         builder:
                          //             (context) =>
                          //                 ListGamePage(nama: namaSiswa),
                          //       ),
                          //     );
                          //   },
                          //   Colors.green,
                          // );
                        });
                      },
                      child: Text(
                        "Lihat Permainan Lain nya",
                        style: GoogleFonts.exo(
                          fontSize: 14.sp,
                          color: Colors.deepOrangeAccent,
                        ),
                      ),
                    ),
                    // Gap(8.sp),
                    // ElevatedButton(
                    //   onPressed: () {
                    //     Navigator.push(
                    //       context,
                    //       MaterialPageRoute(
                    //         builder: (context) => ListGamePage(nama: namaSiswa),
                    //       ),
                    //     );
                    //   },
                    //   child: Text(
                    //     "Lihat Permaianan Lainnya",
                    //     style: GoogleFonts.exo(
                    //       fontSize: 14.sp,
                    //       color: Colors.deepOrangeAccent,
                    //     ),
                    //   ),
                    // ),
                  ],
                ),
              ],
            ),
          ),
        ),
      );
    },
  );
}
