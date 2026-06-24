import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:sanak_app/widgets/rukunCard.dart';
import 'package:sizer/sizer.dart';

class BerandaPage extends StatefulWidget {
  final String nama;
  const BerandaPage({super.key, required this.nama});

  @override
  State<BerandaPage> createState() => _BerandaPageState();
}

class _BerandaPageState extends State<BerandaPage> {
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            // Define the colors for the gradient
            colors: [Colors.white, Colors.green],
            // Define where the gradient starts
            begin: Alignment.topLeft,
            // Define where the gradient ends
            end: Alignment.bottomRight,
          ),
          // image: DecorationImage(
          //   image: AssetImage(
          //     "assets/png/arb1.png",
          //   ), // Use AssetImage for local files
          //   fit: BoxFit.cover, // Ensures the image covers the entire container
          // ),
        ),
        child: Column(
          children: [
            Flexible(
              flex: 1,
              child: Container(
                // color: Colors.amberAccent,
                // decoration: BoxDecoration(color: Colors.orangeAccent),
                child: Center(
                  child: Container(
                    margin: EdgeInsets.only(top: 14.sp),
                    width: 80.w,
                    // height: 60.h,
                    decoration: BoxDecoration(
                      color: Colors.transparent,
                      borderRadius: BorderRadius.only(
                        topLeft: Radius.circular(20.sp),
                        topRight: Radius.circular(20.sp),
                        bottomLeft: Radius.circular(30.sp),
                        bottomRight: Radius.circular(30.sp),
                      ),
                      image: DecorationImage(
                        image: AssetImage(
                          "assets/png/carwel.png",
                        ), // Use AssetImage for local files
                        fit:
                            BoxFit
                                .cover, // Ensures the image covers the entire container
                      ),
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        Container(
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.only(
                              topLeft: Radius.circular(20.sp),
                              topRight: Radius.circular(20.sp),
                              bottomLeft: Radius.circular(15.sp),
                              bottomRight: Radius.circular(15.sp),
                            ),
                          ),
                          height: 10.h,

                          child: Column(
                            children: [
                              Gap(12.sp),
                              Text(
                                "Assalamualaikum ${widget.nama}",
                                style: GoogleFonts.fuzzyBubbles(
                                  textStyle: TextStyle(
                                    fontSize: 18.sp,

                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),

                              Text(
                                "Selamat Datang Di SANAK",
                                style: GoogleFonts.ubuntu(
                                  textStyle: TextStyle(
                                    fontSize: 14.sp,
                                    //
                                    // fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                              Text(
                                "Media Belajar Sholat Anak",
                                style: GoogleFonts.ubuntu(
                                  textStyle: TextStyle(
                                    fontSize: 14.sp,

                                    // fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),

                              Row(),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  // CartoonCard(
                  //   backgroundColor: HexColor("#F7CA68"), // Hijau Mint
                  //   child: Padding(
                  //     padding: const EdgeInsets.all(16.0),
                  //     child: Column(
                  //       children: [
                  //         const SizedBox(height: 12),
                  //         Text(
                  //           "Assalamualikum",
                  //           style: GoogleFonts.comicNeue(
                  //             textStyle: TextStyle(
                  //               fontSize: 20.sp,
                  //               color: Colors.black,
                  //               fontWeight: FontWeight.bold,
                  //             ),
                  //           ),
                  //         ),

                  //         Text(
                  //           widget.nama,
                  //           style: GoogleFonts.comicNeue(
                  //             textStyle: TextStyle(
                  //               fontSize: 20.sp,
                  //               color: Colors.white,
                  //               fontWeight: FontWeight.bold,
                  //             ),
                  //           ),
                  //         ),
                  //       ],
                  //     ),
                  //   ),
                  // ),
                ),
              ),
            ),
            Gap(20.sp),
            Flexible(
              flex: 2,
              child: Container(
                margin: EdgeInsets.all(15.sp),
                width: double.infinity,
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.teal),
                  borderRadius: BorderRadius.all(Radius.circular(20.sp)),
                  color: Colors.white,
                ),
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Rukuncard(
                          imgpath: "assets/png/iconbelajar/1.png",
                          ket1: "Niat",
                          ket2: "",
                        ),
                        Rukuncard(
                          imgpath: "assets/png/iconbelajar/3.png",
                          ket1: "Takbiratul",
                          ket2: "Ihram",
                        ),
                        Rukuncard(
                          imgpath: "assets/png/iconbelajar/4.png",
                          ket1: "Membaca",
                          ket2: "Alfatihah",
                        ),
                        Rukuncard(
                          imgpath: "assets/png/iconbelajar/5.png",
                          ket1: "Rukuk",
                          ket2: "",
                        ),
                      ],
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Rukuncard(
                          imgpath: "assets/png/iconbelajar/6.png",
                          ket1: "I'tidal",
                          ket2: "",
                        ),
                        Rukuncard(
                          imgpath: "assets/png/iconbelajar/7.png",
                          ket1: "Sujud",
                          ket2: "Ihram",
                        ),
                        Rukuncard(
                          imgpath: "assets/png/iconbelajar/8.png",
                          ket1: "Duduk 2",
                          ket2: "Sujud",
                        ),
                        Rukuncard(
                          imgpath: "assets/png/iconbelajar/9.png",
                          ket1: "Tahyat",
                          ket2: "Awal",
                        ),
                      ],
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Rukuncard(
                          imgpath: "assets/png/iconbelajar/10.png",
                          ket1: "Tahyat",
                          ket2: "Akhir",
                        ),
                        Rukuncard(
                          imgpath: "assets/png/iconbelajar/11.png",
                          ket1: "Salam",
                          ket2: "Kanan",
                        ),
                        Rukuncard(
                          imgpath: "assets/png/iconbelajar/12.png",
                          ket1: "Salam",
                          ket2: "Kiri",
                        ),
                        Rukuncard(
                          imgpath: "assets/png/iconbelajar/13.png",
                          ket1: "Tartib",
                          ket2: "",
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
