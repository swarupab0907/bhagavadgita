import 'package:bhagavadgita/appcolors/colors.dart';
import 'package:flutter/material.dart';

class BottomNavigationWidget extends StatelessWidget {
  final int selectedIndex;
  final Function(int) onTap;

  const BottomNavigationWidget({
    super.key,
    required this.selectedIndex,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height:70,
      margin:EdgeInsets.all(10),
      decoration: BoxDecoration(color:AppColors.cardBackground,borderRadius: BorderRadius.circular(20),
        border: Border.all(color:AppColors.button,width:3),

        boxShadow: [
          BoxShadow( color: Colors.black.withOpacity(0.08), blurRadius: 10, offset: const Offset(0, 3),),
        ],
      ),

      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          bottomItem(Icons.home_outlined, 'Home', 0),
          bottomItem(Icons.menu_book_outlined, 'Chapters', 1),
          bottomItem(Icons.auto_stories_outlined, 'Slokam', 2),
          bottomItem(Icons.person_outline, 'Profile', 3),
        ],
      ),
    );
  }

  Widget bottomItem(IconData icon, String label, int index) {
    bool isSelected = selectedIndex == index;

    return GestureDetector(
      onTap: () {
        onTap(index);
      },
         child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          AnimatedContainer(
            duration: const Duration(milliseconds: 300),
            width: 40,
            height: 40,
            decoration: BoxDecoration( shape: BoxShape.circle,
              color: isSelected
                  ? const Color.fromARGB(255, 186, 97, 172)
                  : Colors.transparent,
            ),
            child: Icon(icon,size: 24, color: isSelected
                  ? AppColors.primary
                  : const Color.fromARGB(255, 235, 179, 227)
            ),
          ),
          SizedBox(height: 2),
          Text(label,style: TextStyle(fontSize: 15,
          color: isSelected
                   ? AppColors.primary
                   : const Color.fromARGB(255, 235, 179, 227),
              fontWeight: isSelected
                  ? FontWeight.bold
                  : FontWeight.normal,
            ),
          ),
        ],
      ),
    );
  }
}