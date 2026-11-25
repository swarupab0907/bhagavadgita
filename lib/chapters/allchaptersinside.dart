import 'package:bhagavadgita/appcolors/colors.dart';
import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class AllChptersInsideScreen extends StatefulWidget {
  final int chapterNumber;
  final String chapterName;
  final int totalSlokas;

  const AllChptersInsideScreen({
    super.key,
    required this.chapterNumber,
    required this.chapterName,
    required this.totalSlokas,
  });

  @override
  State<AllChptersInsideScreen> createState() =>
      _AllChptersInsideScreenState();
}

class _AllChptersInsideScreenState extends State<AllChptersInsideScreen> {

  int selectedSloka = 1;
  bool isSaved = false;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor:AppColors.cardBackground,
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16,vertical: 12,
              ),
              child: Row(
                children: [
                  IconButton( onPressed: () {
                      Navigator.pop(context);
                    },
                    icon: const Icon(
                      Icons.arrow_back_ios_new,
                      color:Colors.black,
                    ),
                  ),
                  Expanded(
                    child: Column(
                      crossAxisAlignment:
                          CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Chapter ${widget.chapterNumber}',
                          style: TextStyle(color:Colors.black,fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Text(
                          widget.chapterName,
                          style:TextStyle(color: Colors.grey,fontSize: 12,
                          ),
                        ),
                      ],
                    ),
                  ),
                  IconButton(
                    onPressed: () {
                      setState(() {
                        isSaved = !isSaved;
                      });
                    },
                    icon: Icon(
                      isSaved
                          ? Icons.favorite
                          : Icons.favorite_border,
                      color: isSaved ? Colors.red : Colors.grey,
                      size: 26,
                    ),
                  ),
                ],
              ),
            ),

            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                ),
                child: Column(
                  children: [
                    slokaSelector(),
                    SizedBox(height: 18),
                    sanskritCard(),
                     SizedBox(height: 16),
                    transliterationCard(),
                     SizedBox(height: 16),

                    meaningCard(),

                   SizedBox(height: 16),
                    lifeLessonCard(),
                   SizedBox(height: 16),
                    videoCard(),
                     SizedBox(height: 20),
                    actionButtons(),
                    SizedBox(height: 20),
                    navigationButtons(),
                     SizedBox(height: 25),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // SLOKA SELECTOR

  Widget slokaSelector() {
    return Container(
      padding: const EdgeInsets.all(16),

      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color:AppColors.primary,width: 1.5
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment:
                MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Select Sloka',
                style: TextStyle(
                  color:AppColors.button,
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                ),
              ),

              Text(
                '$selectedSloka / ${widget.totalSlokas}',
                style: TextStyle(
                  color:AppColors.primary,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
           SizedBox(height: 12),
          SizedBox(
            height: 45,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: widget.totalSlokas,
              itemBuilder: (context, index) {
                int slokaNumber = index + 1;
                bool selected =
                    selectedSloka == slokaNumber;
                return GestureDetector(
                  onTap: () {
                    setState(() {
                      selectedSloka = slokaNumber;
                    });
                  },

                  child: Container(
                    width: 45,
                    margin:EdgeInsets.only(
                      right: 8,
                    ),
                    decoration: BoxDecoration(
                      color: selected
                          ? AppColors.primary
                          :  Color(0xFFF2E8FC),
                      borderRadius:
                          BorderRadius.circular(12),
                    ),
                    alignment: Alignment.center,
                    child: Text(
                      '$slokaNumber',
                      style: TextStyle(
                        color: selected
                            ? Colors.white
                            : AppColors.heading,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
  // SANSKRIT SLOKA
  Widget sanskritCard() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(22),

      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [
            Color(0xFF45146F),
            Color(0xFF712C96),
            Color(0xFF4B167D),
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),

        borderRadius: BorderRadius.circular(24),

        boxShadow: [
          BoxShadow(
            color:AppColors.primary.withOpacity(0.20),
            blurRadius: 15,
            offset:  Offset(0, 5),
          ),
        ],
      ),

      child: Column(
        children: [
          Row(
            mainAxisAlignment:
                MainAxisAlignment.spaceBetween,
            children: [
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 7,
                ),

                decoration: BoxDecoration(
                  color: AppColors.primary,
                  border:Border.all(color: Colors.black),
                  borderRadius: BorderRadius.circular(20),
                ),

                child: Text(
                  'SLOKA $selectedSloka',
                  style: TextStyle(
                    color:Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 12,
                  ),
                ),
              ),
            ],
          ),
           SizedBox(height: 25),
          Text(
            'धृतराष्ट्र उवाच ।\n'
            'धर्मक्षेत्रे कुरुक्षेत्रे समवेता युयुत्सवः ।\n'
            'मामकाः पाण्डवाश्चैव किमकुर्वत सञ्जय ॥',
            textAlign: TextAlign.center,
            style: TextStyle(
              color: Color.fromARGB(255, 234, 213, 174),
              fontSize: 23,
              height: 1.8,
              fontWeight: FontWeight.w600,
            ),
          ),
           SizedBox(height: 20),
          Container(
            height: 1,
            color: Colors.white.withOpacity(0.2),
          ),

          SizedBox(height: 15),

          Row(
            mainAxisAlignment:
                MainAxisAlignment.center,
            children: [
               Icon(
                Icons.volume_up,
                color: Color(0xFFFFD875),
              ),
               SizedBox(width: 8),
              Text(
                'Listen to Sanskrit Sloka',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 13,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
  // TRANSLITERATION
  Widget transliterationCard() {
    return detailCard(
      icon: Icons.translate,
      title: 'Transliteration',
      child: const Text(
        'dhṛtarāṣṭra uvāca\n'
        'dharma-kṣetre kuru-kṣetre samavetā yuyutsavaḥ\n'
        'māmakāḥ pāṇḍavāś caiva kim akurvata sañjaya',

        style: TextStyle(
          fontSize: 15,
          color: Color(0xFF6D5580),
          fontStyle: FontStyle.italic,
          height: 1.8,
        ),
      ),
    );
  }

  // MEANING

  Widget meaningCard() {
    return detailCard(
      icon: Icons.menu_book_rounded,
      title: 'Meaning in Telugu',

      child: const Text(
        'ధృతరాష్ట్రుడు సంజయునితో ఇలా అడిగాడు: '
        'ధర్మక్షేత్రమైన కురుక్షేత్రంలో యుద్ధం చేయడానికి '
        'సమావేశమైన నా కుమారులు, పాండవులు ఏమి చేశారు?',
        style: TextStyle(
          color: Color(0xFF4D3563),
          fontSize: 15,
          height: 1.8,
        ),
      ),
    );
  }

  // LIFE LESSON

  Widget lifeLessonCard() {
    return detailCard(
      icon: Icons.lightbulb_outline,
      title: 'Life Lesson',

      child: const Text(
        'Before making an important decision, '
        'understand the situation clearly and '
        'observe the actions of everyone involved.',

        style: TextStyle(
          color: Color(0xFF4D3563),
          fontSize: 15,
          height: 1.7,
        ),
      ),
    );
  }

  // REUSABLE DETAILS CARD

  Widget detailCard({
    required IconData icon,
    required String title,
    required Widget child,
  }) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),

      decoration: BoxDecoration(
        color: Colors.white,
        
        borderRadius: BorderRadius.circular(20),

        border: Border.all(
          color:Color.fromARGB(255, 203, 198, 212),
        ),

        boxShadow: [
          BoxShadow(
            color:AppColors.primary,
            blurRadius: 10,
            offset: const Offset(0, 3),
          ),
        ],
      ),

      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [

          Row(
            children: [

              Container(
                padding: const EdgeInsets.all(10),

                decoration: BoxDecoration(
                  color: const Color(0xFFF1E4FC),
                  borderRadius:
                      BorderRadius.circular(12),
                ),

                child: Icon(
                  icon,
                  color:AppColors.heading,
                  size: 22,
                ),
              ),

               SizedBox(width: 12),

              Text(
                title,
                style: TextStyle(
                  color:AppColors.primary,
                  fontWeight: FontWeight.bold,
                  fontSize: 17,
                ),
              ),
            ],
          ),

           SizedBox(height: 15),

          child,
        ],
      ),
    );
  }

  // VIDEO CARD

  Widget videoCard() {
    return Container(
      padding: const EdgeInsets.all(16),

      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            const Color(0xFFF1E4FC),
            Colors.white,
          ],
        ),

        borderRadius: BorderRadius.circular(20),

        border: Border.all(
          color: const Color.fromARGB(255, 196, 188, 208),
        ),
      ),

      child: Column(
        crossAxisAlignment:
            CrossAxisAlignment.start,
        children: [

          Row(
            children: [

              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color:AppColors.description,
                  borderRadius:
                      BorderRadius.circular(12),
                ),

                child: const Icon(
                  Icons.play_circle_outline,
                  color: Colors.white,
                ),
              ),

               SizedBox(width: 12),

              Expanded(
                child: Text(
                  'Related Video',
                  style: TextStyle(
                    color: AppColors.heading,
                    fontSize: 17,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),

          SizedBox(height: 12),

           Text(
            'Explore the deeper meaning of this '
            'sloka through spiritual commentary.',
            style: TextStyle(
              color: Color(0xFF6D5580),
              fontSize: 14,
              height: 1.5,
            ),
          ),

           SizedBox(height: 15),

         SizedBox(
  width: double.infinity,
  child: ElevatedButton.icon(
    onPressed: () async {
      final Uri url = Uri.parse(
        'https://www.youtube.com/',
      );

      await launchUrl(
        url,
        mode: LaunchMode.externalApplication,
      );
    },
    icon:Icon(Icons.play_arrow),
    label:Text('Watch Related Video'),
    style: ElevatedButton.styleFrom(
      backgroundColor:AppColors.button,
      foregroundColor: Colors.white,
      padding: const EdgeInsets.symmetric(
        vertical: 13,
      ),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(14),
      ),
    ),
  ),
)        ],
      ),
    );
  }

  // LISTEN + SAVE

  Widget actionButtons() {
    return Row(
      children: [

        Expanded(
          child: ElevatedButton.icon(
            onPressed: () {
              // Audio play functionality
            },
            icon:Icon(Icons.headphones),
            label:Text('Listen'),
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.amberAccent,
              foregroundColor: AppColors.primary,
              padding: const EdgeInsets.symmetric(
                vertical: 14,
              ),
              shape: RoundedRectangleBorder(
                borderRadius:
                    BorderRadius.circular(15),
              ),
            ),
          ),
        ),

         SizedBox(width: 12),

        Expanded(
          child: OutlinedButton.icon(
            onPressed: () {
              setState(() {
                isSaved = !isSaved;
              });
            },

            icon: Icon(
              isSaved
                  ? Icons.favorite
                  : Icons.favorite_border,
            ),
            label: Text(
              isSaved ? 'Saved' : 'Save Sloka',
            ),

            style: OutlinedButton.styleFrom(
              foregroundColor:AppColors.heading,
              side: BorderSide(color:AppColors.primary),
              padding: const EdgeInsets.symmetric(
                vertical: 14,
              ),

              shape: RoundedRectangleBorder(
                borderRadius:
                    BorderRadius.circular(15),
              ),
            ),
          ),
        ),
      ],
    );
  }

  // PREVIOUS AND NEXT

  Widget navigationButtons() {
    return Row(
      children: [

        Expanded(
          child: OutlinedButton(
            onPressed: selectedSloka > 1
                ? () {
                    setState(() {
                      selectedSloka--;
                    });
                  }
                : null,

            child:Row(
              mainAxisAlignment:
                  MainAxisAlignment.center,
              children: [
                Icon(Icons.arrow_back_ios, size: 15),
                Text('Previous'),
              ],
            ),

            style: OutlinedButton.styleFrom(
              foregroundColor:AppColors.primary,
              padding: const EdgeInsets.symmetric(
                vertical: 15,
              ),
            ),
          ),
        ),

       SizedBox(width: 12),

        Expanded(
          child: ElevatedButton(
            onPressed: selectedSloka <
                    widget.totalSlokas
                ? () {
                    setState(() {
                      selectedSloka++;
                    });
                  }
                : null,

            style: ElevatedButton.styleFrom(
              backgroundColor:AppColors.button,
              foregroundColor: Colors.white,
              padding: const EdgeInsets.symmetric(
                vertical: 15,
              ),
            ),

            child:Row(
              mainAxisAlignment:
                  MainAxisAlignment.center,
              children: [
                Text('Next'),
                Icon(Icons.arrow_forward_ios,
                    size: 15),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
//GestureDetector(
//   onTap: () {
//     Navigator.push(
//       context,
//       MaterialPageRoute(
//         builder: (context) => SlokaDetailScreen(
//           chapterNumber: number,
//           chapterName: title,
//           totalSlokas: number == 1 ? 47 : 20,
//         ),
//       ),
//     );
//   },

//   child: Container(
//     // Nee existing chapter card code
//   ),
// )