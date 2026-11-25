import 'package:bhagavadgita/appcolors/colors.dart';
import 'package:bhagavadgita/reusablewidgets/textwidget.dart';
import 'package:flutter/material.dart';

class ReadingHistoryScreen extends StatelessWidget {
  const ReadingHistoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor:AppColors.cardBackground,
      appBar: AppBar(
        backgroundColor: AppColors.cardBackground,
        elevation: 0,
        leading:BackButton(color:Colors.black
        ),
        title:CustomText(text:'Reading History',fontSize: 20,color:Colors.black),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                gradient:LinearGradient(
                  colors: [
                    Color(0xFFEAD9FF),
                    Color(0xFFFFF0E0),
                  ],
                ),
                borderRadius: BorderRadius.circular(20),),
              child:Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(Icons.history_rounded,color:AppColors.heading,size: 35,),
                  SizedBox(height: 10),
                  CustomText(text: 'Your Reading Journey',fontSize: 20,color:AppColors.button,),
                  SizedBox(height: 5),
                  CustomText(text: 'Continue your journey of wisdom \n'
                  'through Bhagavad Gita', fontSize:15 ,color: AppColors.primary,)
                ],
              ),
            ),
            SizedBox(height: 25),
            CustomText(text: 'Recently Read',fontSize:20,color: AppColors.heading,),
             SizedBox(height: 15),
            historyCard(
              chapter: 'Chapter 1',
              title: 'Arjuna Vishada Yoga',
              sloka: 'Sloka 1 - 10',
              progress: 0.3,
              date: 'Today',
            ),

            historyCard(
              chapter: 'Chapter 2',
              title: 'Sankhya Yoga',
              sloka: 'Sloka 1 - 20',
              progress: 0.6,
              date: 'Yesterday',
            ),

            historyCard(
              chapter: 'Chapter 3',
              title: 'Karma Yoga',
              sloka: 'Sloka 1 - 15',
              progress: 0.4,
              date: '2 days ago',
            ),

            historyCard(
              chapter: 'Chapter 4',
              title: 'Jnana Karma Sanyasa Yoga',
              sloka: 'Sloka 1 - 10',
              progress: 0.2,
              date: '3 days ago',
            ),
          ],
        ),
      ),
    );
  }
//-----------------------------historycard
  Widget historyCard({
    required String chapter,
    required String title,
    required String sloka,
    required double progress,
    required String date,
  }) {
    return Container(
      width: double.infinity,
      margin:EdgeInsets.only(bottom: 15),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,borderRadius: BorderRadius.circular(18),border: Border.all(
      color: const Color(0xFFE8D5F5),
        ),
      ),
      child: Column(
        children: [
          Row(
            children: [
              Container(
                width: 55,
                height: 55,
                decoration: BoxDecoration( color:const Color.fromARGB(255, 231, 222, 244),
                  borderRadius: BorderRadius.circular(15),
                ),
                child:Icon(Icons.menu_book_rounded,color:AppColors.primary,size: 28,
                ),
              ),
              SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CustomText(text:chapter,fontSize: 15,color: AppColors.button,),
                     SizedBox(height: 4),
                     CustomText(text: title,fontSize: 18,color: AppColors.description,),
                    SizedBox(height: 4),
                    CustomText(text: sloka,color:Colors.grey,fontSize: 12,)
                  ],
                ),
              ),
             Icon(Icons.arrow_forward_ios_rounded,color: AppColors.description,
                size: 16,
              ),
            ],
          ),

          SizedBox(height: 15),

          Row(
            children: [
              Expanded(
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(10),
                  child: LinearProgressIndicator(
                    value: progress,
                    minHeight: 7,
                    backgroundColor: const Color(0xFFEDE0F7),
                    valueColor: const AlwaysStoppedAnimation(
                      AppColors.primary,
                    ),
                  ),
                ),
              ),
              SizedBox(width: 10),
              Text(
                '${(progress * 100).toInt()}%',
                style: const TextStyle(
                  color:AppColors.primary,
                  fontWeight: FontWeight.bold,
                  fontSize: 12,
                ),
              ),
            ],
          ),
          SizedBox(height: 10),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              CustomText(text: date,fontSize: 12,color: Colors.grey,),
               CustomText(text: 'Continue Reading',color:AppColors.primary,fontSize: 12,)
              
            ],
          ),
        ],
      ),
    );
  }
}