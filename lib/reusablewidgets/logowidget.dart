import 'package:bhagavadgita/appcolors/colors.dart';
import 'package:flutter/material.dart';

class CustomCircleContainer extends StatelessWidget {
  final Widget child;

  const CustomCircleContainer({
    super.key,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 100,
      width: 100,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(
          color: AppColors.button,
          width: 1,
        ),
      ),
      child: ClipOval(
        child: child,
      ),
    );
  }
}