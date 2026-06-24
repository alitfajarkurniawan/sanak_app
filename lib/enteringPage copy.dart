import 'package:flutter/material.dart';
import 'package:flutter_sliding_up_panel/sliding_up_panel_widget.dart';
import 'package:gap/gap.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:sanak_app/widgets/cartoonbutton.dart';
import 'package:sizer/sizer.dart';

class Enteringpage extends StatefulWidget {
  const Enteringpage({super.key});

  @override
  State<Enteringpage> createState() => _EnteringpageState();
}

class _EnteringpageState extends State<Enteringpage> {
  SlidingUpPanelController panelController = SlidingUpPanelController();
  late ScrollController scrollController;
  @override
  void initState() {
    scrollController = ScrollController();
    scrollController.addListener(() {
      if (scrollController.offset >=
              scrollController.position.maxScrollExtent &&
          !scrollController.position.outOfRange) {
        panelController.expand();
      } else if (scrollController.offset <=
              scrollController.position.minScrollExtent &&
          !scrollController.position.outOfRange) {
        panelController.anchor();
      } else {}
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Scaffold(
          body: Container(
            decoration: BoxDecoration(
              image: DecorationImage(
                image: AssetImage("assets/jpg/taj.jpg"),
                fit: BoxFit.cover,
              ),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Flexible(
                  flex: 3,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'SANAK',
                        style: GoogleFonts.lobster(
                          textStyle: TextStyle(
                            fontSize: 37.sp,
                            color: Colors.blueGrey,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                Flexible(
                  flex: 4,
                  child: Container(
                    // height: double.infinity,
                    // width: double.infinity,
                    // color: Colors.redAccent,
                    child: Text(
                      'Aplikasi Belajar Sholat Anak',
                      style: GoogleFonts.ubuntu(
                        textStyle: TextStyle(
                          fontSize: 19.sp,
                          color: Colors.black,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                ),
                Gap(45.h),
                // Flexible(flex: 4, child: Image.asset('assets/png/walking.png')),
                Flexible(
                  child: SizedBox(
                    height: 8.h,
                    width: 60.w,
                    child: CartoonButton(
                      color: Colors.amber,
                      onPressed: () {
                        print("object");
                        panelController.expand();
                      },
                      child: Text(
                        'Ayo, Mulai Belajar !',
                        style: GoogleFonts.ubuntu(
                          textStyle: TextStyle(
                            fontSize: 17.sp,
                            color: Colors.black,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
        SlidingUpPanelWidget(
          enableOnTap: true,
          controlHeight: 50.0,
          anchor: 0.4,
          minimumBound: 20,
          upperBound: 20,
          panelController: panelController,

          child: Container(
            height: 100.h,
            width: 100.w,
            color: Colors.white,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Text(
                  'Panel Konten',
                  style: GoogleFonts.ubuntu(
                    textStyle: TextStyle(
                      fontSize: 20.sp,
                      color: Colors.black,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
