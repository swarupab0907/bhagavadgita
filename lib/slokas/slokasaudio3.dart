// ================= SCREEN 3 =================
import 'package:bhagavadgita/appcolors/colors.dart';
import 'package:bhagavadgita/reusablewidgets/textwidget.dart';
import 'package:bhagavadgita/slokas/chaptersinsideslokas1.dart';
import 'package:flutter/material.dart';

class SlokasAudioScreen extends StatefulWidget {
  final GitaChapter chapter;
  final int initialIndex;

  const SlokasAudioScreen({
    super.key,
    required this.chapter,
    required this.initialIndex,
  });

  @override
  State<SlokasAudioScreen> createState() =>
      _SlokasAudioScreenState();
}

class _SlokasAudioScreenState
    extends State<SlokasAudioScreen> {

  late int currentIndex;

  bool isPlaying = false;

  @override
  void initState() {
    super.initState();

    currentIndex = widget.initialIndex;
  }

  // Current Sloka

  Sloka get currentSloka =>
      widget.chapter.slokas[currentIndex];

  // Previous Sloka

  void previousSloka() {
    if (currentIndex > 0) {
      setState(() {
        currentIndex--;
        isPlaying = false;
      });
    }
  }

  // Next Sloka

  void nextSloka() {
    if (currentIndex <
        widget.chapter.slokas.length - 1) {
      setState(() {
        currentIndex++;
        isPlaying = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      backgroundColor: AppColors.cardBackground,

      appBar: AppBar(
        backgroundColor: AppColors.cardBackground,
        elevation: 0,
        leading: IconButton(
          icon: Icon(Icons.arrow_back,color:AppColors.heading,
          ),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
        title:CustomText(text: 'Sloka ${currentSloka.number}',color: AppColors.heading,fontSize: 20,),
        actions: [
          IconButton(
            icon: Icon(Icons.bookmark_border,color:AppColors.primary,),
            onPressed: () {},
          ),

        ],
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color:AppColors.primary,
                borderRadius: BorderRadius.circular(18),
              ),

              child: Row(
                children: [
                  Icon(Icons.menu_book,color: goldColor,size: 30,
                  ),
                   SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        CustomText(text: 'Chapter ${widget.chapter.number}',fontSize: 15,color: AppColors.secondary,),
                         SizedBox(height: 5),
                         CustomText(text:widget.chapter.name,color: AppColors.cardBackground,fontSize: 16, )

                      ],
                    ),
                  ),

                ],
              ),
            ),

             SizedBox(height: 25),

            _contentCard(
              title: 'SANSKRIT',
              child: CustomText(text: currentSloka.sanskrit,color: AppColors.primary,fontSize: 22,)
            ),

             SizedBox(height: 15),

            _contentCard(
              title: 'TRANSLITERATION',
              child:
              CustomText(text: currentSloka.transliteration,color: AppColors.primary,fontSize:16,)
              
            ),
             SizedBox(height: 15),
            _contentCard(
              title: 'MEANING',
              child:
               CustomText(text: currentSloka.meaning,color: AppColors.primary,fontSize:16,),
            ),

             SizedBox(height: 25),

            _audioPlayer(),

         SizedBox(height: 25),

            Row(
              children: [

                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: currentIndex > 0
                        ? previousSloka
                        : null,

                    icon: const Icon(
                      Icons.skip_previous,
                    ),

                    label: Text('Previous',style: TextStyle(fontSize: 15,fontWeight: FontWeight.bold)),

                    style: OutlinedButton.styleFrom(
                      foregroundColor: AppColors.button,
                      side: BorderSide(
                        color:AppColors.button,width: 2
                      ),
                      padding: const EdgeInsets.symmetric(
                        vertical: 15,
                      ),
                    ),
                  ),
                ),

                 SizedBox(width: 15),

                Expanded(
                  child: ElevatedButton.icon(
                    onPressed:
                        currentIndex <
                                widget.chapter.slokas.length - 1
                            ? nextSloka
                            : null,

                    icon:Icon(
                      Icons.skip_next,
                    ),

                    label: Text('Next Sloka',style: TextStyle(fontSize: 15,fontWeight: FontWeight.bold),),

                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.button,
                      foregroundColor: AppColors.primary,
                      padding: const EdgeInsets.symmetric(
                        vertical: 15,
                      ),
                    ),
                  ),
                ),

              ],
            ),

            const SizedBox(height: 20),

          ],
        ),
      ),
    );
  }

  // ================= REUSABLE CONTENT CARD =================

  Widget _contentCard({
    required String title,
    required Widget child,
  }) {

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),

      decoration: BoxDecoration(
        color:AppColors.cardBackground,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color:AppColors.secondary,
        ),
      ),

      child: Column(
        children: [
          CustomText(text: title,fontSize: 12,color: AppColors.button,),

           SizedBox(height: 20),

          child,

        ],
      ),
    );
  }

  // ================= REUSABLE AUDIO PLAYER =================

  Widget _audioPlayer() {

    return Container(
      padding: const EdgeInsets.all(20),

      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [
            Color(0xFF45205F),
            Color(0xFF28143E),
          ],
        ),
        borderRadius: BorderRadius.circular(22),
        border: Border.all(
          color: goldColor.withOpacity(0.3),
        ),
      ),

      child: Column(
        children: [
          Row(
            children: [
              Icon(Icons.headphones,color: goldColor,size: 25,
              ),
               SizedBox(width: 10),
              Expanded(
                child: Text(
                  'Sloka ${currentSloka.number} Audio',
                  style: TextStyle(
                    color: whiteColor,
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),

            ],
          ),

          SizedBox(height: 25),


          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [

              IconButton(
                onPressed: previousSloka,
                icon: Icon(
                  Icons.skip_previous,
                  color: whiteColor,
                  size: 35,
                ),
              ),

              const SizedBox(width: 15),

              Container(
                height: 65,
                width: 65,

                decoration: BoxDecoration(
                  color:AppColors.button,
                  shape: BoxShape.circle,
                  boxShadow: [
                    BoxShadow(
                      color: goldColor.withOpacity(0.3),
                      blurRadius: 20,
                    ),
                  ],
                ),

                child: IconButton(
                  onPressed: () {
                    setState(() {
                      isPlaying = !isPlaying;
                    });
                  },

                  icon: Icon(
                    isPlaying
                        ? Icons.pause
                        : Icons.play_arrow,
                    color: backgroundColor,
                    size: 35,
                  ),
                ),
              ),

               SizedBox(width: 15),

              IconButton(
                onPressed: nextSloka,
                icon: Icon(
                  Icons.skip_next,
                  color: whiteColor,
                  size: 35,
                ),
              ),

            ],
          ),

         SizedBox(height: 20),
          Slider(
            value: 0,
            min: 0,
            max: 100,
            activeColor:AppColors.button,
            inactiveColor: Colors.white24,

            onChanged: (value) {},
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                '0:00',
                style: TextStyle(
                  color: Colors.white70,
                  fontSize: 12,
                ),
              ),
              Text(
                '0:35',
                style: TextStyle(
                  color: Colors.white70,
                  fontSize: 12,
                ),
              ),

            ],
          ),

         SizedBox(height: 15),

          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [

              Icon(
                Icons.speed,
                color: goldColor,
                size: 18,
              ),

             SizedBox(width: 8),

              Text(
                'Playback Speed  1x',
                style: TextStyle(
                  color: whiteColor,
                  fontSize: 13,
                ),
              ),

            ],
          ),

        ],
      ),
    );
  }
}