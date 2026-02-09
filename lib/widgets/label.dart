import 'dart:ui';

import 'package:flutter/material.dart';

class Label extends StatelessWidget {
  final String text;
  final FontWeight fontWeight;
  final double fontSize;
  final Color color;
  const Label(
      {super.key,
      required this.text,
      this.fontWeight = FontWeight.w500,
      this.fontSize = 10.0,
      this.color = Colors.white});

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style:
          TextStyle(fontWeight: fontWeight, fontSize: fontSize, color: color),
    );
  }
}
