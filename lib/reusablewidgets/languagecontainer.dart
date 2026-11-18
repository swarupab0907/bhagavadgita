
import 'package:flutter/material.dart';
import 'package:bhagavadgita/appcolors/colors.dart';

class LanguageOption extends StatelessWidget {

  final String language;
  final IconData icon;
  final bool isSelected;
  final VoidCallback onTap;

  const LanguageOption({
    super.key,
    required this.language,
    required this.icon,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 55,
        width: double.infinity,
        decoration: BoxDecoration(
          color:isSelected ?  const Color.fromARGB(255, 246, 231, 243) : Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: isSelected
                ? AppColors.button
                : Colors.grey,
            width: isSelected ? 2 : 1,
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SizedBox(width: 20),
            Icon( icon,size: 25,color:isSelected ? AppColors.heading : Colors.grey,
            ),
             SizedBox(width: 20),

            Text(language,
              style:
              TextStyle( fontSize: 20,fontWeight: FontWeight.bold,color: isSelected ? AppColors.heading : Colors.grey,),
            ),

          ],
        ),
      ),
    );
  }
}
