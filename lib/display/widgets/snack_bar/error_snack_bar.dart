import 'package:flutter/material.dart';

void showErrorSnackBar(
  BuildContext context,
  String message, {
  int? secondsActive,
}) {
  ScaffoldMessenger.of(
    context,
  ).showSnackBar(ErrorSnackBar.create(context, message, secondsActive));
}

class ErrorSnackBar {
  static SnackBar create(
    BuildContext context,
    String message,
    int? secondsActive,
  ) {
    return SnackBar(
      content: SelectableText(
        message,
        textAlign: TextAlign.center,
        style: TextStyle(
          color: Colors.black,
          fontSize: 14,
          fontWeight: FontWeight.w400,
        ),
      ),
      backgroundColor: Colors.red,
      duration: Duration(seconds: secondsActive ?? 6),
    );
  }
}
