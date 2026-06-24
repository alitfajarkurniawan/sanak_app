import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

class CartoonCard extends StatelessWidget {
  final Widget child;
  final Color backgroundColor;
  final double borderRadius;
  final double borderWidth;
  final Color borderColor;
  final Offset shadowOffset;

  const CartoonCard({
    Key? key,
    required this.child,
    this.backgroundColor = Colors.white,
    this.borderRadius = 16.0,
    this.borderWidth = 3.5,
    this.borderColor = Colors.black,
    this.shadowOffset = const Offset(6, 6),
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      // Dekorasi untuk bayangan keras (Hard Shadow)
      decoration: BoxDecoration(
        color: borderColor,
        borderRadius: BorderRadius.circular(borderRadius),
      ),
      child: Transform.translate(
        // Menggeser konten sedikit berlawanan arah bayangan
        offset: Offset(-shadowOffset.dx, -shadowOffset.dy),
        child: Container(
          width: 70.w,
          decoration: BoxDecoration(
            image: DecorationImage(
              image: AssetImage(
                "assets/png/carwel.png",
              ), // Use AssetImage for local files
              fit:
                  BoxFit
                      .fitHeight, // Ensures the image covers the entire container
            ),
            // color: backgroundColor,
            borderRadius: BorderRadius.circular(borderRadius),
            border: Border.all(color: borderColor, width: borderWidth),
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(borderRadius - borderWidth),
            child: child,
          ),
        ),
      ),
    );
  }
}
