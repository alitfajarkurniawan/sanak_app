// import 'package:flutter/material.dart';
// import 'package:gap/gap.dart';
// import 'package:google_fonts/google_fonts.dart';
// import 'package:hexcolor/hexcolor.dart';
// import 'package:sanak_app/widgets/cartoonListile.dart';
// import 'package:sizer/sizer.dart';

// class SholatPage extends StatefulWidget {
//   const SholatPage({super.key});

//   @override
//   State<SholatPage> createState() => _SholatPageState();
// }

// class _SholatPageState extends State<SholatPage> {
//   @override
//   Widget build(BuildContext context) {
//     return SafeArea(
//       child: Center(
//         child: Container(
//           decoration: BoxDecoration(
//             gradient: LinearGradient(
//               // Define the colors for the gradient
//               colors: [HexColor("#99F8FF"), HexColor("#D3FDFF")],
//               // Define where the gradient starts
//               begin: Alignment.topCenter,
//               // Define where the gradient ends
//               end: Alignment.bottomCenter,
//             ),
//           ),
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.center,
//             mainAxisAlignment: MainAxisAlignment.center,
//             children: [
//               Container(
//                 margin: EdgeInsets.fromLTRB(15.sp, 20.sp, 15.sp, 20.sp),
//                 padding: EdgeInsets.only(
//                   left: 20.sp,
//                   right: 20.sp,
//                   top: 10.sp,
//                   bottom: 10.sp,
//                 ),
//                 decoration: BoxDecoration(
//                   gradient: LinearGradient(
//                     // Define the colors for the gradient
//                     colors: [HexColor("A9F4FD"), HexColor("D3FBFE")],
//                     // Define where the gradient starts
//                     begin: Alignment.topLeft,
//                     // Define where the gradient ends
//                     end: Alignment.bottomRight,
//                   ),
//                   borderRadius: BorderRadius.all(Radius.circular(50.sp)),
//                 ),
//                 child: Row(
//                   crossAxisAlignment: CrossAxisAlignment.center,
//                   mainAxisAlignment: MainAxisAlignment.center,
//                   children: [
//                     Column(
//                       crossAxisAlignment: CrossAxisAlignment.start,
//                       mainAxisAlignment: MainAxisAlignment.center,
//                       children: [
//                         Text(
//                           "Pilih Sholat Lima Waktu Yang",
//                           style: GoogleFonts.roboto(
//                             textStyle: TextStyle(
//                               fontSize: 16.sp,

//                               fontWeight: FontWeight.bold,
//                             ),
//                           ),
//                         ),
//                         Text(
//                           "Ingin Kamu Belajar Tunaikan yaa!",
//                           style: GoogleFonts.roboto(
//                             textStyle: TextStyle(
//                               fontSize: 16.sp,

//                               fontWeight: FontWeight.bold,
//                             ),
//                           ),
//                         ),
//                       ],
//                     ),
//                     Gap(15.sp),
//                     Container(
//                       padding: EdgeInsets.all(10.sp),
//                       decoration: BoxDecoration(
//                         color: Colors.amber[400],
//                         borderRadius: BorderRadius.all(Radius.circular(50.sp)),
//                       ),
//                       child: Icon(Icons.access_time_outlined, size: 25.sp),
//                     ),
//                   ],
//                 ),
//               ),
//               Container(
//                 margin: EdgeInsets.all(12.sp),
//                 decoration: BoxDecoration(
//                   color: Colors.white,
//                   borderRadius: BorderRadius.all(Radius.circular(15.sp)),
//                 ),
//                 height: 60.h,
//                 child: ListView(
//                   children: [
//                     CartoonListTile(
//                       title: "Sholat Subuh",
//                       subtitle: "2 Rakaat",
//                       bgColor: Colors.amberAccent,
//                     ),
//                     CartoonListTile(
//                       title: "Sholat Dhuhur",
//                       subtitle: "4 Rakaat",
//                       bgColor: Colors.greenAccent,
//                     ),
//                     CartoonListTile(
//                       title: "Sholat Ashar",
//                       subtitle: "4 Rakaat",
//                       bgColor: Colors.blueAccent,
//                     ),
//                     CartoonListTile(
//                       title: "Sholat Magrib",
//                       subtitle: "3 Rakaat",
//                       bgColor: Colors.purpleAccent,
//                     ),
//                     CartoonListTile(
//                       title: "Sholat Isya",
//                       subtitle: "4 Rakaat",
//                       bgColor: Colors.blue,
//                     ),
//                   ],
//                 ),
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }
