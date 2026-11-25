
import 'package:bhagavadgita/appcolors/colors.dart';
import 'package:bhagavadgita/slokas/slokasscreen2.dart';
import 'package:flutter/material.dart';

// ================= COLORS =================

const Color backgroundColor = Color(0xFF180828);
const Color cardColor = Color(0xFF28163D);
const Color goldColor = Color(0xFFE9B450);
const Color whiteColor = Color(0xFFFFF5E5);

// ================= SLOKA MODEL =================

class Sloka {
  final int number;
  final String sanskrit;
  final String transliteration;
  final String meaning;

  Sloka({
    required this.number,
    required this.sanskrit,
    required this.transliteration,
    required this.meaning,
  });
}

// ================= CHAPTER MODEL =================

class GitaChapter {
  final int number;
  final String name;
  final int totalSlokas;
  final List<Sloka> slokas;

  GitaChapter({
    required this.number,
    required this.name,
    required this.totalSlokas,
    required this.slokas,
  });
}

// ================= CHAPTER DATA =================

final List<GitaChapter> chapters = [
  GitaChapter(
    number: 1,
    name: 'Arjuna Vishada Yoga',
    totalSlokas: 47,
    slokas: [
      Sloka(
        number: 1,
        sanskrit:
            'धर्मक्षेत्रे कुरुक्षेत्रे समवेता युयुत्सवः ।\n'
            'मामकाः पाण्डवाश्चैव किमकुर्वत सञ्जय ॥',
        transliteration:
            'Dharmakshetre Kurukshetre samaveta yuyutsavah\n'
            'Mamakah pandavashchaiva kimakurvata sanjaya',
        meaning:
            'O Sanjaya, after gathering on the holy field of Kurukshetra, '
            'eager to fight, what did my sons and the sons of Pandu do?',
      ),
      Sloka(
        number: 2,
        sanskrit:
            'दृष्ट्वा तु पाण्डवानीकं व्यूढं दुर्योधनस्तदा ।\n'
            'आचार्यमुपसङ्गम्य राजा वचनमब्रवीत् ॥',
        transliteration:
            'Drishtva tu pandavaneekam vyudham duryodhanastada\n'
            'Acharyam upasangamya raja vachanam abravit',
        meaning:
            'Seeing the army of the Pandavas arranged in formation, '
            'King Duryodhana approached his teacher and spoke.',
      ),
      Sloka(
        number: 3,
        sanskrit:
            'पश्यैतां पाण्डुपुत्राणामाचार्य महतीं चमूम् ।\n'
            'व्यूढां द्रुपदपुत्रेण तव शिष्येण धीमता ॥',
        transliteration:
            'Pashyaitam panduputranam acharya mahatim chamum\n'
            'Vyudham drupadaputrena tava shishyena dhimata',
        meaning:
            'O teacher, behold this mighty army of the sons of Pandu, '
            'arranged by your intelligent disciple, the son of Drupada.',
      ),
    ],
  ),

  GitaChapter(
    number: 2,
    name: 'Sankhya Yoga',
    totalSlokas: 72,
    slokas: [
      Sloka(
        number: 1,
        sanskrit:
            'सञ्जय उवाच ।\n'
            'तं तथा कृपयाविष्टमश्रुपूर्णाकुलेक्षणम् ।',
        transliteration:
            'Sanjaya Uvacha\n'
            'Tam tatha kripayavishtam ashrupurnakulekshanam',
        meaning:
            'Sanjaya said: Seeing Arjuna filled with compassion, '
            'his eyes full of tears and distressed...',
      ),
      Sloka(
        number: 2,
        sanskrit:
            'श्रीभगवानुवाच ।\n'
            'कुतस्त्वा कश्मलमिदं विषमे समुपस्थितम् ।',
        transliteration:
            'Shri Bhagavan Uvacha\n'
            'Kutastva kashmalam idam vishame samupasthitam',
        meaning:
            'The Supreme Lord said: How has this weakness come upon you '
            'at this critical moment?',
      ),
    ],
  ),

  GitaChapter(
    number: 3,
    name: 'Karma Yoga',
    totalSlokas: 43,
    slokas: [],
  ),
  GitaChapter(
    number: 4,
    name: 'Jnana Karma Sanyasa Yoga',
    totalSlokas: 42,
    slokas: [],
  ),
  GitaChapter(
    number: 5,
    name: 'Karma Sanyasa Yoga',
    totalSlokas: 29,
    slokas: [],
  ),
  GitaChapter(
    number: 6,
    name: 'Dhyana Yoga',
    totalSlokas: 47,
    slokas: [],
  ),
  GitaChapter(
    number: 7,
    name: 'Jnana Vijnana Yoga',
    totalSlokas: 30,
    slokas: [],
  ),
  GitaChapter(
    number: 8,
    name: 'Akshara Brahma Yoga',
    totalSlokas: 28,
    slokas: [],
  ),
  GitaChapter(
    number: 9,
    name: 'Raja Vidya Raja Guhya Yoga',
    totalSlokas: 34,
    slokas: [],
  ),
  GitaChapter(
    number: 10,
    name: 'Vibhuti Yoga',
    totalSlokas: 42,
    slokas: [],
  ),
  GitaChapter(
    number: 11,
    name: 'Vishwarupa Darshana Yoga',
    totalSlokas: 55,
    slokas: [],
  ),
  GitaChapter(
    number: 12,
    name: 'Bhakti Yoga',
    totalSlokas: 20,
    slokas: [],
  ),
  GitaChapter(
    number: 13,
    name: 'Kshetra Kshetrajna Vibhaga Yoga',
    totalSlokas: 34,
    slokas: [],
  ),
  // GitaChapter(
  //   number: 14,
  //   name: 'Gunatraya Vibhaga Yoga',
  //   totalSlokas: 27,
  //   slokas: [],
  // ),
  // GitaChapter(
  //   number: 15,
  //   name: 'Purushottama Yoga',
  //   totalSlokas: 20,
  //   slokas: [],
  // ),
  // GitaChapter(
  //   number: 16,
  //   name: 'Daivasura Sampad Vibhaga Yoga',
  //   totalSlokas: 24,
  //   slokas: [],
  // ),
  // GitaChapter(
  //   number: 17,
  //   name: 'Shraddhatraya Vibhaga Yoga',
  //   totalSlokas: 28,
  //   slokas: [],
  // ),
  // GitaChapter(
  //   number: 18,
  //   name: 'Moksha Sanyasa Yoga',
  //   totalSlokas: 78,
  //   slokas: [],
  // ),
];

//ui screen

class ChaptersInSideClokas extends StatelessWidget {
    final VoidCallback onBackTap;

  const ChaptersInSideClokas({
    super.key,
    required this.onBackTap,
  });


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor:AppColors.cardBackground,

      appBar: AppBar(
        backgroundColor:AppColors.cardBackground,
        elevation: 0,
      leading: IconButton(
  onPressed: onBackTap,//In statelesswidget we call like this  
  icon: const Icon(Icons.arrow_back),
),
        title: Text(
          'Bhagavad Gita',
          style: TextStyle(
            color:Colors.black,
            fontSize: 24,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Sacred Chapters',
              style: TextStyle(
                color:AppColors.button,
                fontSize: 28,
                fontWeight: FontWeight.bold,
              ),
            ),

            SizedBox(height:5),
            Text(
              'Explore all 18 chapters of Bhagavad Gita',
              style: TextStyle(
                color:AppColors.heading,
                fontSize: 14,fontWeight: FontWeight.bold
              ),
            ),
             SizedBox(height: 20),
            Container(
              height: 110,
              padding: const EdgeInsets.all(18),

              decoration: BoxDecoration(
              
                image: DecorationImage(
        image: AssetImage('assets/images/bhagavatgita10.webp',),
        fit: BoxFit.cover, opacity: 0.6,
        colorFilter: ColorFilter.mode(
          Colors.black.withOpacity(0.3),
          BlendMode.darken,
        ),
      ),
                borderRadius: BorderRadius.circular(20),
              ),

              child: Row(
                children: [

                  Icon(
                    Icons.auto_awesome,
                    color:AppColors.heading,
                    size: 40,
                  ),
                   SizedBox(width: 15),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          '18 Chapters',
                          style: TextStyle(
                            color:AppColors.primary,
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        SizedBox(height: 5),
                        Text(
                          '700 Sacred Slokas',
                          style: TextStyle(
                            color:AppColors.heading,
                            fontSize: 12,fontWeight: FontWeight.bold
                          ),
                        ),

                      ],
                    ),
                  ),

                ],
              ),
            ),

             SizedBox(height: 25),
            ...chapters.map((chapter) {
              return _chapterCard(
                context,
                chapter,
              );

            }),
          ],
        ),
      ),
    );
  }

  // chaptercard

  Widget _chapterCard(
    BuildContext context,
    GitaChapter chapter,
  ) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => SlokasScreen(
              chapter: chapter,
            ),
          ),
        );

      },

      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(18),
          color: const Color.fromARGB(255, 227, 227, 239),
          border: Border.all(
            color:Color.fromARGB(255, 220, 204, 247),
            
          ),
          boxShadow: [
  BoxShadow(
    color: Colors.purple.withOpacity(0.15),
    blurRadius: 10,
    spreadRadius: 1,
    offset: Offset(0, 4),
  ),
],
        ),

        child: Row(
          children: [
            Container(
              height: 48,
              width: 48,
              decoration: BoxDecoration(
                color:const Color.fromARGB(255, 239, 227, 238),
                borderRadius: BorderRadius.circular(14),
              ),

              child: Center(
                child: Text(
                  chapter.number.toString().padLeft(2, '0'),
                  style: TextStyle(
                    color:AppColors.primary,
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),
              ),
            ),

             SizedBox(width: 15),

            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    chapter.name,
                    style: TextStyle(
                      color:AppColors.heading,
                      fontSize: 15,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                 SizedBox(height: 5),

                  Text(
                    '${chapter.totalSlokas} Slokas',
                    style: TextStyle(
                      color:AppColors.description,
                      fontSize: 12,
                    ),
                  ),

                ],
              ),
            ),

            // Arrow

            Icon(
              Icons.chevron_right,
              color:AppColors.primary,
              size: 28,
            ),

          ],
        ),
      ),
    );
  }
}