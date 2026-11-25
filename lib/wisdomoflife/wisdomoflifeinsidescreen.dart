
import 'package:bhagavadgita/appcolors/colors.dart';
import 'package:bhagavadgita/reusablewidgets/textwidget.dart';
import 'package:flutter/material.dart';

class WisdomoflifeInsideScreen extends StatelessWidget {
  const WisdomoflifeInsideScreen({super.key});

  final List<Map<String, dynamic>> categories = const [
    {
      'title': 'Stress & Anxiety',
      'subtitle': 'Find inner peace',
      'icon': Icons.waves,
    },
    {
      'title': 'Self-Confidence',
      'subtitle': 'Build a stronger you',
      'icon': Icons.landscape,
    },
    {
      'title': 'Relationships',
      'subtitle': 'Create deeper bonds',
      'icon': Icons.favorite_border,
    },
    {
      'title': 'Decision Making',
      'subtitle': 'Find clarity',
      'icon': Icons.balance,
    },
    {
      'title': 'Failure & Setbacks',
      'subtitle': 'Rise with wisdom',
      'icon': Icons.trending_up,
    },
    {
      'title': 'Purpose & Meaning',
      'subtitle': 'Discover your path',
      'icon': Icons.explore,
    },
    // {
    //   'title': 'Anger',
    //   'subtitle': "Respond, don't react",
    //   'icon': Icons.local_fire_department,
    // },
    // {
    //   'title': 'Fear',
    //   'subtitle': 'Find courage',
    //   'icon': Icons.shield_outlined,
    // },
    // {
    //   'title': 'Discipline',
    //   'subtitle': 'Build better habits',
    //   'icon': Icons.track_changes,
    // },
    // {
    //   'title': 'Confusion',
    //   'subtitle': 'Gain perspective',
    //   'icon': Icons.help_outline,
    // },
    // {
    //   'title': 'Material Success',
    //   'subtitle': 'Balance and grow',
    //   'icon': Icons.diamond_outlined,
    // },
    // {
    //   'title': 'Inner Peace',
    //   'subtitle': 'Experience stillness',
    //   'icon': Icons.spa_outlined,
    // },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor:AppColors.cardBackground,

      appBar: AppBar(
        backgroundColor:AppColors.cardBackground,
        elevation: 0,
        foregroundColor:AppColors.heading,
        title:CustomText(text: 'Wisdom for Your Life',fontSize: 20,)
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CustomText(text: 'PRACTICAL SPIRITUAL GUIDANCE',fontSize:15,color: AppColors.button,),
            SizedBox(height: 10),
               CustomText(text: 'Find Wisdom for Your Life',fontSize:25,color: AppColors.primary,),

           SizedBox(height: 8),
             CustomText(text: 'Real life questions. Timeless answers.',fontSize:15,color: AppColors.secondary,),
           
             SizedBox(height: 22),
            GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: categories.length,
              gridDelegate:
                  const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
                mainAxisExtent: 150,
              ),
              itemBuilder: (context, index) {
                final category = categories[index];
                return Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(color:AppColors.cardBackground,borderRadius: BorderRadius.circular(18),
                    border: Border.all(color:AppColors.secondary,),),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Container(
                        height: 48,
                        width: 48,
                        decoration: BoxDecoration(color:AppColors.primary,shape: BoxShape.circle,
                          border: Border.all(color: const Color(0xFFE9B450),),
                        ),
                        child: Icon(category['icon'],color:AppColors.cardBackground,size: 24,
                        ),
                      ),

                     SizedBox(height: 12),
                     CustomText(text:category['title'],fontSize:15,color: AppColors.button,),
                       SizedBox(height: 5),
                       CustomText(text:category['subtitle'],fontSize:12,color: AppColors.primary,),
                    ],
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
