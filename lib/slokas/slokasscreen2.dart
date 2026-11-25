// ================= SCREEN 2 =================

import 'package:bhagavadgita/appcolors/colors.dart';
import 'package:bhagavadgita/slokas/chaptersinsideslokas1.dart';
import 'package:bhagavadgita/slokas/slokasaudio3.dart';
import 'package:flutter/material.dart';

class SlokasScreen extends StatelessWidget {
  final GitaChapter chapter;

  const SlokasScreen({
    super.key,
    required this.chapter,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor:AppColors.cardBackground,

      appBar: AppBar(
        backgroundColor: AppColors.cardBackground,
        elevation: 0,

        leading: IconButton(
          icon: Icon(
            Icons.arrow_back,
            color:Colors.black,
          ),
          onPressed: () {
            Navigator.pop(context);
          },
        ),

        title: Text(
          'Chapter ${chapter.number}',
          style: TextStyle(
            color:Colors.black,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),

      body: Column(
        children: [

          Container(
            margin: const EdgeInsets.all(20),
            padding: const EdgeInsets.all(20),

            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [
                  Color(0xFF45205F),
                  Color(0xFF28143E),
                ],
              ),
              borderRadius: BorderRadius.circular(20),
            ),

            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [

                // Chapter Name

                Text(
                  chapter.name,
                  style: TextStyle(
                    color:Colors.white,
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 8),

                // Sloka Count

                Text(
                  '${chapter.totalSlokas} Slokas',
                  style: TextStyle(
                    color:Colors.amberAccent,
                    fontSize: 14,
                  ),
                ),

                const SizedBox(height: 15),

                // Play All Button

                SizedBox(
                  width: double.infinity,

                  child: ElevatedButton.icon(
                    onPressed: () {

                      if (chapter.slokas.isNotEmpty) {

                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => SlokasAudioScreen(
                              chapter: chapter,
                              initialIndex: 0,
                            ),
                          ),
                        );

                      } else {

                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text(
                              'Sloka audio and data will be added soon.',style: TextStyle(fontSize: 15,
                              fontWeight: FontWeight.bold),
                            ),
                          ),
                        );

                      }

                    },

                    icon: const Icon(
                      Icons.play_arrow,
                    ),

                    label: const Text(
                      'Play All Slokas',
                    ),

                    style: ElevatedButton.styleFrom(
                      backgroundColor: goldColor,
                      foregroundColor: backgroundColor,
                      padding: const EdgeInsets.symmetric(
                        vertical: 14,
                      ),
                    ),
                  ),
                ),

              ],
            ),
          ),


          Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: 20,
            ),

            child: Row(
              children: [

                Text(
                  'Slokas',
                  style: TextStyle(
                    color:AppColors.primary,
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const Spacer(),

                Text(
                  '${chapter.slokas.length} Available',
                  style: TextStyle(
                    color:AppColors.heading,
                    fontSize: 13,
                  ),
                ),

              ],
            ),
          ),

          const SizedBox(height: 15),


          Expanded(
            child: chapter.slokas.isEmpty

                // Empty State

                ? Center(
                    child: Text(
                      'Slokas will be added soon',
                      style: TextStyle(
                        color:Colors.blueGrey,
                      ),
                    ),
                  )

                // Slokas List

                : ListView.builder(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 20,
                    ),

                    itemCount: chapter.slokas.length,

                    itemBuilder: (context, index) {

                      final sloka = chapter.slokas[index];

                      return _slokaCard(
                        context,
                        sloka,
                        index,
                      );

                    },
                  ),
          ),

        ],
      ),
    );
  }

  // ================= REUSABLE SLOKA CARD =================

  Widget _slokaCard(
    BuildContext context,
    Sloka sloka,
    int index,
  ) {
    return GestureDetector(
      onTap: () {

        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => SlokasAudioScreen(
              chapter: chapter,
              initialIndex: index,
            ),
          ),
        );

      },

      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.all(16),

        decoration: BoxDecoration(
        //  color: cardColor,
          borderRadius: BorderRadius.circular(18),
          border: Border.all(
            color: AppColors.heading
          ),
        ),

        child: Row(
          children: [

            // Sloka Number

            Container(
              height: 40,
              width: 40,

              decoration: BoxDecoration(
                color:AppColors.description,
                borderRadius: BorderRadius.circular(12),
              ),

              child: Center(
                child: Text(
                  sloka.number.toString(),
                  style: TextStyle(
                    color:Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),

             SizedBox(width: 12),

            // Sloka Details

            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [

                  Text(
                    'Sloka ${sloka.number}',
                    style: TextStyle(
                      color:AppColors.button,
                      fontSize: 15,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                   SizedBox(height: 8),

                  Text(
                    sloka.sanskrit,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      color:AppColors.heading,
                      fontSize: 13,
                    ),
                  ),

                ],
              ),
            ),

            // Play Icon

            Icon(
              Icons.play_circle_outline,
              color: AppColors.primary,
              size: 28,
            ),

          ],
        ),
      ),
    );
  }
}