import 'package:bhagavadgita/appcolors/colors.dart';
import 'package:bhagavadgita/reusablewidgets/textwidget.dart';
import 'package:flutter/material.dart';

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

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
          icon: Icon(Icons.arrow_back_ios_new, color: AppColors.primary,size: 20,),
        ),
        title: CustomText(text: 'About Us',fontSize: 20,color: AppColors.primary,
        ),
      ),

      body: Stack(
        children: [
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: Container(
              height: 180,
              decoration: BoxDecoration(gradient: LinearGradient(begin: Alignment.topCenter,end: Alignment.bottomCenter,
                  colors: [
                    AppColors.cardBackground.withOpacity(0),
                    const Color.fromARGB(255, 219, 194, 215)
                  ],
                ),
              ),
            ),
          ),

          SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 25),
              child: Column(
                children: [
                  SizedBox(height: 35),
                  Container(
                    height: 110,
                    width: 110,
                    decoration: BoxDecoration(color: Colors.white,shape: BoxShape.circle,border: Border.all(color: AppColors.heading,width: 1.5,
                      ),
                    ),
                    child: Image.asset('assets/images/logobh.webp',fit: BoxFit.fill,)
                  ),
                   SizedBox(height: 15),
                  CustomText(
                    text: 'Bhagavad Gita',fontSize: 26,color: AppColors.primary,
                  ),
                       SizedBox(height: 25),
                  CustomText(
                    text:
                        'SRK Gita is a spiritual learning platform '
                        'dedicated to spreading the timeless wisdom '
                        'of the Bhagavad Gita to help individuals '
                        'live a more meaningful, balanced, and '
                        'purposeful life.',fontSize: 15,color: AppColors.primary,),
                            SizedBox(height: 35),
                  Container(
                    width: double.infinity,
                    padding:EdgeInsets.all(18),
                    decoration: BoxDecoration(color: Colors.white.withOpacity(0.7),borderRadius: BorderRadius.circular(15),
                    border: Border.all(color: AppColors.heading.withOpacity(0.3),),
                    ),

                    child: Column(
                      children: [
                        CustomText(text: 'Our Mission',fontSize: 18,color: AppColors.primary,
                        ),
                            SizedBox(height: 10),
                        CustomText(
                          text:
                              'To bring the teachings of Bhagavad Gita '
                              'into everyday life through spiritual '
                              'learning, reflection, and practice.',
                          fontSize: 14,color: AppColors.primary,
                        ),
                      ],
                    ),
                  ),
                         SizedBox(height: 25),
                  
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}