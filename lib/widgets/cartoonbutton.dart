import 'package:flutter/material.dart';

class CartoonButton extends StatefulWidget {
  final Widget child;
  final Color color;
  final VoidCallback onPressed;

  const CartoonButton({
    super.key,
    required this.child,
    required this.color,
    required this.onPressed,
  });

  @override
  State<CartoonButton> createState() => _CartoonButtonState();
}

class _CartoonButtonState extends State<CartoonButton> {
  bool _isPressed = false;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      // Efek visual saat tombol ditekan
      onTapDown: (_) => setState(() => _isPressed = true),
      onTapUp: (_) => setState(() => _isPressed = false),
      onTapCancel: () => setState(() => _isPressed = false),
      onTap: widget.onPressed,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 100), // Durasi animasi penekanan
        // Saat ditekan, tombol sedikit turun (mengurangi offset shadow)
        margin: EdgeInsets.only(
          top: _isPressed ? 4 : 0, // Menggeser ke bawah 4 piksel saat ditekan
          bottom: _isPressed ? 0 : 4, // Mengembalikan ke posisi awal
        ),
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
        decoration: BoxDecoration(
          color: widget.color,
          borderRadius: BorderRadius.circular(12), // Sudut membulat
          // Border tebal khas gaya kartun/komik
          border: Border.all(color: Colors.black, width: 3),
          boxShadow: [
            if (!_isPressed) // Shadow hanya muncul saat tidak ditekan
              const BoxShadow(
                color: Colors.black,
                // Shadow tegas (offset) tanpa blur, khas Neubrutalism
                offset: Offset(0, 4),
                blurRadius: 0,
              ),
          ],
        ),
        child: DefaultTextStyle(
          style: const TextStyle(
            color: Colors.black,
            fontWeight: FontWeight.bold,
            fontSize: 18,
          ),
          child: Center(
            child: widget.child,
          ), // Pastikan konten tombol di tengah
        ),
      ),
    );
  }
}
