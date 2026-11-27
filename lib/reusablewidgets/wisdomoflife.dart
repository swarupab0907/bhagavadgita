
import 'package:bhagavadgita/appcolors/colors.dart';
import 'package:bhagavadgita/reusablewidgets/textwidget.dart';
import 'package:flutter/material.dart';

class WisdomVerse {
  final String chapter;
  final String sloka;
  final String meaning;
  final String message;

  WisdomVerse({
    required this.chapter,
    required this.sloka,
    required this.meaning,
    required this.message,
  });
}

class WisdomPopup {

  static void show({
    required BuildContext context,
    required String title,
    required List<WisdomVerse> verses,
  }) {

    showDialog(
      context: context,
      builder: (context) {

        return Dialog(
          backgroundColor:AppColors.cardBackground,
          insetPadding: const EdgeInsets.symmetric(
            horizontal: 15,
            vertical: 25,
          ),
          child: Container(
            height: MediaQuery.of(context).size.height * 0.85,
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: AppColors.cardBackground,
              borderRadius: BorderRadius.circular(25),
              border: Border.all(
                color:AppColors.primary,width: 2
              ),
            ),

            child: Column(
              children: [
                Row(
                  children: [
                     Icon(Icons.auto_awesome,color:AppColors.heading,
                    ),

                     SizedBox(width: 8),

                     Expanded(
                      child: CustomText(text: 'WISDOM FOR YOU',fontSize: 15,color: AppColors.primary,)
                    ),

                    IconButton(onPressed: () {
                        Navigator.pop(context);
                      },
                      icon:Icon(Icons.close, color:AppColors.heading,
                      ),
                    ),
                  ],
                ),
                Align(
                  alignment: Alignment.centerLeft,
                  child:CustomText(text: title,fontSize: 20,color: AppColors.button,)
                ),
               SizedBox(height: 15),
                Divider(
                  color:AppColors.description,
                ),
                 SizedBox(height: 10),
                Expanded(
                  child: ListView.builder(
                    itemCount: verses.length,
                    itemBuilder: (context, index) {
                      final verse = verses[index];
                      return Container(
                        width: double.infinity,
                        margin: const EdgeInsets.only(bottom: 14),
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(color:AppColors.cardBackground,borderRadius: BorderRadius.circular(20),
                          border: Border.all(color:AppColors.secondary,width: 2
                          ),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                 CustomText(text: verse.chapter,fontSize: 15,color:AppColors.heading ,),
                            SizedBox(height: 18),
                              CustomText(text: verse.sloka,fontSize: 18,color: AppColors.heading,),
                             SizedBox(height: 16),
                            CustomText(text: verse.meaning,fontSize: 15,color: AppColors.primary,),
                           SizedBox(height: 14),
                            Divider(
                              color:AppColors.primary,
                            ),       
                              SizedBox(height: 8),
                               CustomText(text: verse.message,fontSize: 15,color:Colors.grey,),
                         ],
                        ),
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
