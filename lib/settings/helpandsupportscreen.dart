import 'package:bhagavadgita/appcolors/colors.dart';
import 'package:bhagavadgita/reusablewidgets/textwidget.dart';
import 'package:flutter/material.dart';

class HelpSupportScreen extends StatelessWidget {
  const HelpSupportScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.cardBackground,
      appBar: AppBar(
        backgroundColor: AppColors.cardBackground,
        elevation: 0,
        centerTitle: true,leading: IconButton(
          onPressed: () {
            Navigator.pop(context);
          },
          icon: Icon( Icons.arrow_back_ios_new, color: AppColors.primary,size: 20,
          ),
        ),
        title: CustomText(text: 'Help & Support',fontSize: 20,color: AppColors.primary,
        ),
      ),

      body: Padding(
        padding:EdgeInsets.symmetric(horizontal: 15),
        child: Column(
          children: [
             SizedBox(height: 20),
            supportItem(icon: Icons.help_outline,title: 'FAQs',),
             SizedBox(height: 12),
            supportItem(icon: Icons.person_outline,title: 'Contact Us',),
                SizedBox(height: 12),
            supportItem(icon: Icons.report_problem_outlined,title: 'Report an Issue',),
                 SizedBox(height: 12),
            supportItem(icon: Icons.feedback_outlined,title: 'Feedback',),
          ],
        ),
      ),
    );
  }

  Widget supportItem({
    required IconData icon,
    required String title,
  }) {
    return Container(
      decoration: BoxDecoration(
        border: Border.all(color: AppColors.heading.withOpacity(0.5),),
       borderRadius: BorderRadius.circular(12),
      ),

      child: ListTile(
        leading: Icon(icon,color: AppColors.primary,size: 22,),
        title: CustomText(text: title,fontSize: 15,color: AppColors.primary,),
        trailing: Icon(Icons.chevron_right,color: AppColors.primary,
        ),
        onTap: () {
          // Next screen or action
        },
      ),
    );
  }
}