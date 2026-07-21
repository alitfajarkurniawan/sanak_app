import 'package:flutter/material.dart';

void showTopSnackBar(context, String message, Function func) {
  ScaffoldMessenger.of(context).showSnackBar(
    SnackBar(
      onVisible: () {
        func();
      },
      duration: const Duration(milliseconds: 1000),
      backgroundColor: Colors.grey,
      content: Text(message, style: const TextStyle(fontSize: 20)),
    ),
  );
}
