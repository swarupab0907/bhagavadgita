
import 'package:flutter/material.dart';

class CustomText extends StatelessWidget {

  final String text;
  final double fontSize;
  final Color color;
  final TextAlign textAlign;
  final int? maxLines;

  const CustomText({
    super.key,
    required this.text,
    this.fontSize = 16,
    this.color = Colors.black,
    this.textAlign = TextAlign.start,
    this.maxLines,
  });

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
     textAlign: textAlign,maxLines: maxLines,style: TextStyle(fontSize: fontSize,
        color: color, fontWeight: FontWeight.bold,
      ),
    );
  }
}
