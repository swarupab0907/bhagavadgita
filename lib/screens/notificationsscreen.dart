import 'package:bhagavadgita/appcolors/colors.dart';
import 'package:bhagavadgita/reusablewidgets/textwidget.dart';
import 'package:flutter/material.dart';

class NotificationsScreen extends StatelessWidget {
  const NotificationsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.cardBackground,

      appBar: AppBar(
        backgroundColor: AppColors.cardBackground,
        elevation: 0,
        centerTitle: true,

        leading: IconButton(
          onPressed: () {
            Navigator.pop(context);
          },
          icon: Icon(Icons.arrow_back_ios_new,color: AppColors.primary,size: 20,
          ),
        ),
        title: CustomText(text: 'Notifications',fontSize: 20,color: AppColors.primary, ),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 15),
        child: Column(
          children: [
            SizedBox(height: 15),
            notificationItem(
              icon: Icons.play_circle_fill,iconColor: Colors.red,
              title: 'Live Session Today',
              description: 'Shrimad Bhagavad Gita - Chapter 3',
              time: 'Today at 7:00 PM',
            ),
           SizedBox(height: 15),
            notificationItem(
              icon: Icons.school,iconColor: Colors.orange,
              title: 'Course Update',
              description: 'New lesson added in Gita for Daily Life',
              time: '2 hours ago',
            ),
          ],
        ),
      ),
    );
  }

  Widget notificationItem({
    required IconData icon,
    required Color iconColor,
    required String title,
    required String description,
    required String time,
  }) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(color: Colors.white,
        borderRadius: BorderRadius.circular(15),border: Border.all(color: AppColors.heading.withOpacity(0.4),),),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            height: 40,
            width: 40,
            decoration: BoxDecoration(color: iconColor.withOpacity(0.12),borderRadius: BorderRadius.circular(12),),
            child: Icon(icon,color: iconColor,size: 23,
            ),
          ),
              SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CustomText(text: title,fontSize: 15,color: AppColors.primary,
                ),
                SizedBox(height: 5),
                CustomText(
                  text: description,fontSize: 13, color: Colors.black87,
                ),
               SizedBox(height: 5),
                Text(time,style: TextStyle(fontSize: 12,color: AppColors.heading,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}