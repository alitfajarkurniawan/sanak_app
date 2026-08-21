import 'dart:typed_data';

import 'package:flutter/material.dart';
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
          child: Center(child: _buildImage()),
        ),
      ),
    );
  }

  Widget _buildImage() {
    final hasImageLink = linkgambar.trim().isNotEmpty;
    // print(linkgambar);
    if (imageBytes != null) {
      return Image.memory(
        imageBytes!,
        width: 10.w,
        height: 20.h,
        fit: BoxFit.contain,
        // errorBuilder: (context, error, stackTrace) => _imageError(),
      );
    }

    if (!hasImageLink) {
      return const CircularProgressIndicator(color: Colors.white);
    }

    return Image.network(
      linkgambar.trim(),
      width: 30.w,
      height: 20.h,
      fit: BoxFit.contain,
      // loadingBuilder: (context, child, loadingProgress) {
      //   if (loadingProgress == null) return child;
      //   return const CircularProgressIndicator(color: Colors.white);
      // },
      errorBuilder: (context, error, stackTrace) => _imageError(),
    );
  }

  Widget _imageError() {
    return Container(
      width: 10.w,
      height: 20.h,
      decoration: BoxDecoration(
        color: Colors.white24,
        borderRadius: BorderRadius.circular(12.sp),
      ),
      child: Icon(
        Icons.broken_image_outlined,
        color: Colors.white70,
        size: 24.sp,
      ),
    );
  }
}
