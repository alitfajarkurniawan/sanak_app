import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:sanak_app/widgets/dialogBenarSalah.dart';
import 'package:sizer/sizer.dart';

class ContainerJawabangamePilih extends StatelessWidget {
  const ContainerJawabangamePilih({
    super.key,
    required this.benar,
    required this.linkgambar,
    this.imageBytes,
  });

  final int benar;
  final String linkgambar;
  final Uint8List? imageBytes;

  @override
  Widget build(BuildContext context) {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20.sp)),
      color: Colors.brown,
      elevation: 5.sp,
      child: Container(
        decoration: BoxDecoration(
          color: Colors.green,
          borderRadius: BorderRadius.circular(12.sp),
        ),
        margin: EdgeInsets.all(10.sp),
        child: Container(
          color: Colors.brown,
          child: Center(
            child:
                imageBytes != null
                    ? Image.memory(
                      imageBytes!,
                      width: 10.w,
                      height: 20.h,
                      fit: BoxFit.contain,
                    )
                    : linkgambar == ''
                    ? CircularProgressIndicator()
                    : Image.network(
                      linkgambar,
                      width: 10.w,
                      height: 20.h,
                      fit: BoxFit.contain,
                    ),
          ),
        ),
      ),
    );
  }
}
