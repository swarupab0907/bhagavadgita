import 'package:bhagavadgita/appcolors/colors.dart';
import 'package:bhagavadgita/reusablewidgets/textwidget.dart';
import 'package:flutter/material.dart';

class SavedSlokasScreen extends StatelessWidget {
  const SavedSlokasScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor:AppColors.cardBackground,
      appBar: AppBar(
        backgroundColor: AppColors.cardBackground,
        elevation: 0,
        leading: const BackButton(
          color: Color(0xFF4B1D73),
        ),
        title:CustomText(text: 'Saved Slokas',color: Colors.black,fontSize: 20,),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            slokaCard(
              chapter: 'Chapter 2 • Sloka 47',
              sloka: 'कर्मण्येवाधिकारस्ते मा फलेषु कदाचन ।',
              meaning:
                  'నీకు కర్మ చేయడంలోనే అధికారం ఉంది. '
                  'ఫలితాలపై ఆశ పెట్టుకోకూడదు.',
            ),
            // SizedBox(height: 15),
            // slokaCard(
            //   chapter: 'Chapter 4 • Sloka 7',
            //   sloka: 'यदा यदा हि धर्मस्य ग्लानिर्भवति भारत ।',
            //   meaning:
            //       'ధర్మానికి హాని కలిగినప్పుడు, '
            //       'అధర్మం పెరిగినప్పుడు భగవంతుడు అవతరిస్తాడు.',
            // ),
            //  SizedBox(height: 15),
            // slokaCard(
            //   chapter: 'Chapter 18 • Sloka 66',
            //   sloka: 'सर्वधर्मान्परित्यज्य मामेकं शरणं व्रज ।',
            //   meaning:
            //       'అన్ని ధర్మాలను విడిచి నన్ను మాత్రమే '
            //       'శరణు వేడుకో. నేను నిన్ను రక్షిస్తాను.',
            // ),
          ],
        ),
      ),
    );
  }
//----------------------------------------sloka container
  Widget slokaCard({
    required String chapter,
    required String sloka,
    required String meaning,
  }) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color:Color.fromARGB(255, 206, 210, 245),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.menu_book_rounded,color:AppColors.primary
              ),
              SizedBox(width: 8),
              Expanded(
                 child:CustomText(text: chapter,fontSize: 15,color:AppColors.button,)
              ),
               Icon(
                Icons.favorite,
                color: Colors.pink,
              ),
            ],
          ),
          SizedBox(height: 15),
          Text(sloka,textAlign: TextAlign.center,
            style:TextStyle(fontSize: 18,height: 1.8,
            fontWeight: FontWeight.bold,
              color: Color(0xFF4B1D73),
            ),
          ),

           SizedBox(height: 15),

          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color:const Color.fromARGB(255, 227, 222, 236),
              borderRadius: BorderRadius.circular(12),
            ),

            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CustomText(text: 'Meaning',fontSize: 15,color:AppColors.primary,),
                 SizedBox(height: 5),
                Text(
                  meaning,style: const TextStyle(color: Color(0xFF4B1D73),fontSize: 14,height: 1.5,),
                ),
              ],
            ),
          ),
          SizedBox(height: 10),
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
               Icon(Icons.share_outlined,color:AppColors.heading,size: 20,
              ),
              SizedBox(width: 15),
               Icon(Icons.volume_up_outlined,color: AppColors.heading,size: 22,
              ),
            ],
          ),
        ],
      ),
    );
  }
}