
import 'package:flutter/material.dart';
import 'package:bhagavadgita/appcolors/colors.dart';

class CustomButton extends StatelessWidget {

  final String text;
  final VoidCallback onPressed;
  final Color backgroundColor;
  final Color textColor;
  final double height;
  final double width;
  final double fontSize;
  final double borderRadius;

  const CustomButton({
    super.key,
    required this.text,
    required this.onPressed,
    this.backgroundColor = AppColors.button,
    this.textColor = Colors.white,
    this.height = 50,
    this.width = double.infinity,
    required this.fontSize,
    required this.borderRadius,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: height,
      width: width,
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(backgroundColor: backgroundColor,foregroundColor: textColor,
          elevation: 2,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(borderRadius),
          ),
        ),
        child: Text(
          text, style: TextStyle(fontSize: fontSize,fontWeight: FontWeight.bold,color: textColor,
          ),
        ),
      ),
    );
  }
}
