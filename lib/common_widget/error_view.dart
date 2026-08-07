import 'package:flutter/material.dart';

/// Tampilan galat bersama untuk seluruh FutureBuilder.
class ErrorView extends StatelessWidget {
  const ErrorView({super.key, required this.message});

  final String message;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Text(
          message,
          textAlign: TextAlign.center,
          style: const TextStyle(color: Color(0xFF67778E), fontSize: 14),
        ),
      ),
    );
  }
}
