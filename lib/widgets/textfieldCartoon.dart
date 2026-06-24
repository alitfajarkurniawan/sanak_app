import 'package:flutter/material.dart';

class CartoonTextField extends StatefulWidget {
  final TextEditingController controller;
  final String hintText;
  final IconData icon;
  final bool obscureText;
  final bool readOnly;
  final Function ontap;

  const CartoonTextField({
    super.key,
    required this.controller,
    required this.hintText,
    required this.icon,
    this.obscureText = false,
    required this.readOnly,
    required this.ontap,
  });

  @override
  State<CartoonTextField> createState() => _CartoonTextFieldState();
}

class _CartoonTextFieldState extends State<CartoonTextField> {
  // Offset untuk simulasi efek "tekan" pada bayangan
  Offset _shadowOffset = const Offset(6, 6);
  double _borderWidth = 4;

  void _onFocusChanged(bool hasFocus) {
    setState(() {
      if (hasFocus) {
        // Ketika fokus, bayangan sedikit bergeser ke atas/kiri (tertekan)
        _shadowOffset = const Offset(2, 2);
        _borderWidth = 3;
      } else {
        // Kembali ke posisi normal
        _shadowOffset = const Offset(6, 6);
        _borderWidth = 4;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Focus(
      onFocusChange: _onFocusChanged,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 100), // Animasi singkat
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(15), // Sudut lebih melengkung
          border: Border.all(
            color: Colors.black,
            width: _borderWidth,
          ), // Border tebal
          boxShadow: [
            BoxShadow(
              color: Colors.black,
              offset: _shadowOffset, // Offset bayangan yang dianimasikan
              blurRadius: 0, // Tanpa blur
            ),
          ],
        ),
        child: TextField(
          onTap: () {
            widget.ontap();
          },
          readOnly: widget.readOnly,
          controller: widget.controller,
          obscureText: widget.obscureText,
          decoration: InputDecoration(
            prefixIcon: Icon(
              widget.icon,
              color: Colors.black,
              size: 28,
            ), // Ukuran ikon lebih besar
            hintText: widget.hintText,
            hintStyle: const TextStyle(
              fontWeight: FontWeight.w800, // Hint text lebih tebal
              color: Colors.grey,
              fontSize: 18,
            ),
            border: InputBorder.none, // Menghilangkan border asli TextField
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 20,
              vertical: 18, // Padding vertikal lebih besar
            ),
          ),
          style: const TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 20, // Ukuran teks input lebih besar
            color: Colors.black,
          ),
          cursorColor: Colors.blueAccent, // Warna kursor cerah
        ),
      ),
    );
  }
}
