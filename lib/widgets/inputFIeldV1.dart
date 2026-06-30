import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:sizer/sizer.dart';

Widget buildInputField({
  required TextEditingController controller,
  required String hintText,
  required IconData icon,
  bool readOnly = false,
  VoidCallback? onTap,
}) {
  return TextField(
    controller: controller,
    readOnly: readOnly,
    onTap: onTap,
    style: GoogleFonts.nunito(
      fontSize: 13.sp,
      color: const Color(0xFF243127),
      fontWeight: FontWeight.w700,
    ),
    decoration: InputDecoration(
      hintText: hintText,
      hintStyle: GoogleFonts.nunito(
        fontSize: 13.sp,
        color: const Color(0xFF8A938C),
        fontWeight: FontWeight.w600,
      ),
      prefixIcon: Icon(icon, color: const Color(0xFF2E8B57)),
      filled: true,
      fillColor: const Color(0xFFF4F8F2),
      contentPadding: EdgeInsets.symmetric(horizontal: 4.w, vertical: 1.8.h),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: BorderSide.none,
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: const BorderSide(color: Color(0xFFD8E5D7), width: 1.3),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: const BorderSide(color: Color(0xFF2E8B57), width: 2),
      ),
    ),
  );
}
