
import 'package:bhagavadgita/appcolors/colors.dart';
import 'package:bhagavadgita/reusablewidgets/textwidget.dart';
import 'package:bhagavadgita/slokas/chaptersinsideslokas1.dart';
import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class ResourcesScreen extends StatefulWidget {
  const ResourcesScreen({super.key});

  @override
  State<ResourcesScreen> createState() => _ResourcesScreenState();
}

class _ResourcesScreenState extends State<ResourcesScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor:AppColors.cardBackground,
      appBar: AppBar(
        backgroundColor:AppColors.cardBackground,
        elevation: 0,
        title:CustomText(text: 'Resource',fontSize: 20,color: Colors.black,),
        centerTitle: false,
      ),
      body: SingleChildScrollView(
        child: Padding(padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
           CustomText(text: 'Knowledge for a Better You',fontSize:28,color:AppColors.button),
               SizedBox(height: 10),
                CustomText(text: 'Books, videos, audio and tools to deepen your study of Bhagavad Gita.',fontSize:15,
                color:AppColors.primary),
                 SizedBox(height: 25),

              // Explore banner
              Container(
                height:150,
                width: double.infinity,
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20),
                  // gradient: LinearGradient(
                  //   colors: [
                  //     Color(0xFF45205F),
                  //     Color(0xFF28143E),
                  //   ],
                  // ),
                   image: DecorationImage(
        image: AssetImage('assets/images/bhagavatimh.jpg',),
        fit: BoxFit.cover, opacity: 0.6,
        colorFilter: ColorFilter.mode(
          Colors.black.withOpacity(0.3),
          BlendMode.darken,
        ),
      ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    CustomText(text:'Read • Reflect • Practice • Grow',fontSize:20,color:AppColors.heading, ),
                     SizedBox(height: 8),
                     CustomText(text: 'Explore wisdom through different\n learning resources.',fontSize: 15,
                     color: whiteColor,)
                   ],
                ),
              ),
             SizedBox(height: 30),
              CustomText(text:'Browse By Category',fontSize:20,color:Colors.black, ),
              SizedBox(height: 15),
              GridView.count(
                crossAxisCount: 2,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
                childAspectRatio: 1.05,
                children: [
                  _categoryCard(
                    Icons.menu_book_rounded,
                    'Books &\nCommentaries',
                    'Read and reflect',
                  ),

                  _categoryCard( Icons.play_circle_outline,'Videos &\nTalks','Watch and learn', ),
                  _categoryCard(Icons.headphones_rounded,'Audio &\nChanting','Listen and chant', ),
                  _categoryCard(Icons.article_outlined,'Articles &\nBlogs','Read insights',),
                  _categoryCard( Icons.download_rounded,'Downloads &\nPDFs','Save resources', ),
                  _categoryCard(Icons.school_outlined,'Learning\nTools','Practice daily',),
                ],
              ),
              SizedBox(height: 30),
                CustomText(text:'Featured Resource',fontSize:20,color:Colors.black, ),
              SizedBox(height: 8),
              CustomText(text:'Handpicked content to inspire your journey.',fontSize:15,color:AppColors.primary, ),
              const SizedBox(height: 15),
              _featuredCard(
                icon: Icons.menu_book,
                category: 'BOOK',
                title: 'Bhagavad Gita As It Is',
                subtitle: 'A.C. Bhaktivedanta Swami Prabhupada',
             onTap: (){
              launchUrl(
      Uri.parse('https://vedabase.io/en/library/bg/'),
      mode: LaunchMode.externalApplication,
    );
             }
              ),
               SizedBox(height: 10),
              _featuredCard(
                icon: Icons.play_circle,
                category: 'VIDEO',
                title: 'Life Lessons from Gita',
                subtitle: 'Learn about Karma, Dharma and Inner Peace',
               onTap: (){
              launchUrl(
      Uri.parse('https://www.youtube.com/watch?v=ukw0DMLwR4Y'),
      mode: LaunchMode.externalApplication,
    );
             }
              ),
               SizedBox(height: 10),
              _featuredCard(
                icon: Icons.headphones,
                category: 'AUDIO',
                title: 'Gita Slokas Chanting',
                subtitle: 'Listen to beautiful Sanskrit chants',
               onTap: () {
                 
               },
              ),
               SizedBox(height: 12),
              _featuredCard(
                icon: Icons.article,
                category: 'ARTICLE',
                title: 'How to Apply Gita in Daily Life',
                subtitle: 'Practical lessons for everyday living',
               onTap: () {
                showModalBottomSheet(
    context: context,
    isScrollControlled: true,
    backgroundColor: Colors.transparent,
    builder: (context) {
      return _moreWaysPopup(
        title: 'More Ways to Live the Gita',
        subtitle:
            'Extra tips you can practice at work, home, and in quiet moments.',
        steps: [
          {
            'number': '5',
            'title': 'Offer your effort',
            'description':
                'Before a hard task, silently dedicate it — then give your best without fear.',
          },
          {
            'number': '6',
            'title': 'Speak with kindness',
            'description':
                'Choose words that are true, useful, and gentle. Silence is better than harsh speech.',
          },
          {
            'number': '7',
            'title': 'See the same Self in all',
            'description':
                'Treat every person with respect — colleagues, family, strangers alike.',
          },
          {
            'number': '8',
            'title': 'Reduce restless desire',
            'description':
                'When craving rises, ask: “Do I need this, or only want it?” Then decide calmly.',
          },
          {
            'number': '9',
            'title': 'Practice one-pointed focus',
            'description':
                'Give full attention to one thing at a time. Multitasking scatters the mind.',
          },
          {
            'number': '10',
            'title': 'End the day with gratitude',
            'description':
                'Note three good things that happened. Gratitude softens attachment and worry.',
          },
        ],
      );
    },
  );
               },
              ),

               SizedBox(height: 30),
          CustomText(text: 'Curated Learning Paths',fontSize: 20,color: Colors.black,),
               SizedBox(height: 8), 
              Text(
                'Follow step-by-step paths designed for different goals.',
                style: TextStyle(
                  color: Colors.white70,
                  fontSize: 13,
                ),
              ),

             SizedBox(height: 15),

              _learningPath(
                Icons.eco,
                "Beginner's Journey",
                'Start with the basics and build a strong foundation.',
                onTap: () {
  showModalBottomSheet(
    context: context,
    isScrollControlled: true,
    backgroundColor: Colors.transparent,
    builder: (context) {
      return _learningPathPopup(
        title: "Beginner's Journey",
        subtitle: 'A gentle start for first-time readers of the Bhagavad Gita.',
        steps: [
          {
            'title': 'Learn the story setting',
            'description':
                'Know who Krishna and Arjuna are, and why the Gita begins on the battlefield of Kurukshetra.',
          },
          {
            'title': 'Read Chapter 1–2 slowly',
            'description':
                'Focus on Arjuna’s doubt and Krishna’s first teachings on the Self, duty, and equanimity.',
          },
          {
            'title': 'Memorize 3 key verses',
            'description':
                'Choose short verses you can recall in daily stress for clarity and courage.',
          },
          {
            'title': 'Build a 10-minute habit',
            'description':
                'Read or listen for 10 minutes each day. Consistency matters more than speed.',
          },
        ],
      );
    },
  );
},
              ),

              _learningPath(
  Icons.wb_sunny_outlined,
  'Daily Wisdom',
  'Short lessons for everyday inspiration.',
  onTap: () {
    showModalBottomSheet(
      context: context,
      builder: (context) {
        return _learningPathPopup(
          title: 'Daily Wisdom',
          subtitle: 'Find wisdom in every day',
          steps: [
            {
              'title': 'Read One Sloka',
              'description': 'Read one Bhagavad Gita verse every day.',
            },
            {
              'title': 'Understand Its Meaning',
              'description': 'Learn the meaning and message of the verse.',
            },
            {
              'title': 'Reflect on the Lesson',
              'description': 'Think about how it relates to your life.',
            },
          ],
        );
      },
    );
  },
),

              _learningPath(
  Icons.school_outlined,
  'Deep Study',
  'In-depth resources for serious learners.',
  onTap: () {
    showModalBottomSheet(
      context: context,
      builder: (context) {
        return _learningPathPopup(
          title: 'Deep Study',
          subtitle: 'Explore the deeper meaning of the Gita',
          steps: [
            {
              'title': 'Choose a Chapter',
              'description': 'Select a chapter for detailed study.',
            },
            {
              'title': 'Read Every Sloka',
              'description': 'Study each verse carefully.',
            },
            {
              'title': 'Explore Commentary',
              'description': 'Understand different interpretations.',
            },
          ],
        );
      },
    );
  },
),

             _learningPath(
  Icons.track_changes,
  'Practical Life Application',
  'Learn how to apply Gita teachings in real life.',
  onTap: () {
    showModalBottomSheet(
      context: context,
      builder: (context) {
        return _learningPathPopup(
          title: 'Practical Life Application',
          subtitle: 'Apply Gita wisdom in your daily life',
          steps: [
            {
              'title': 'Identify Your Situation',
              'description': 'Think about a challenge in your daily life.',
            },
            {
              'title': 'Learn from the Gita',
              'description': 'Find a teaching that relates to your situation.',
            },
            {
              'title': 'Apply the Teaching',
              'description': 'Practice the lesson in your daily actions.',
            },
          ],
        );
      },
    );
  },
),

              const SizedBox(height: 30),

            ],
          ),
        ),
      ),
    );
  }

//-----------------------------------------reusable widgets -------------------------------

   // Category card
  Widget _categoryCard(
    IconData icon,
    String title,
    String subtitle,
  ) {
    return Container(
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(18),
        border: Border.all(
          color:AppColors.primary,width: 1.5,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Container(
            height: 45,
            width: 45,
            decoration: BoxDecoration(color: AppColors.primary,borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(
              icon,color: AppColors.cardBackground,size: 25,
            ),
          ),
          Text(
            title,style: TextStyle( color: AppColors.button,fontSize: 15,fontWeight: FontWeight.bold, ),),
          Text(subtitle,style: TextStyle(color:AppColors.primary,fontSize: 12,fontWeight:FontWeight.bold),),
        ],
      ),
    );
  }
  // Featured resource card
  Widget _featuredCard({
  required IconData icon,
  required String category,
  required String title,
  required String subtitle,
  required VoidCallback onTap,
}) {
  return GestureDetector(
    onTap: onTap,

    child: Container(
      padding: const EdgeInsets.all(16),

      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(18),
        border: Border.all(
          color:AppColors.primary,
        ),
      ),
      child: Row(
        children: [
          Container(
            height: 75,
            width: 75,
            decoration: BoxDecoration(
              color:AppColors.primary,borderRadius: BorderRadius.circular(15),
            ),
            child: Icon(icon,color: AppColors.cardBackground,size: 35,
            ),
          ),
          SizedBox(width: 15),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text( category,
                  style: TextStyle(color: AppColors.button,fontSize: 18,fontWeight: FontWeight.bold,
                    letterSpacing: 1.5,
                  ),
                ),
                 SizedBox(height: 6),
                Text( title,style: TextStyle(color: AppColors.heading,fontSize: 15,fontWeight: FontWeight.bold,
                  ),
                ),
                 SizedBox(height: 5),
                Text(subtitle,style: TextStyle(color:AppColors.primary,fontSize: 12,fontWeight: FontWeight.bold),
                ),
              ],
            ),
          ),
          Icon(Icons.arrow_forward_ios,color:AppColors.heading,size:20,
          ),
        ],
      ),
    ),
  );
}

  // Learning path card
  Widget _learningPath(
    IconData icon,
    String title,
    String description,
     {
  required VoidCallback onTap,
}) {
    return GestureDetector(
       onTap: onTap,
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(18),border: Border.all(color: AppColors.primary)
        ),
        child: Row(
          children: [
            Container(
              height: 50,
              width: 50,
              decoration: BoxDecoration(color:AppColors.primary,borderRadius: BorderRadius.circular(14),
              ),   
              child: Icon( icon,color: AppColors.cardBackground,size: 27,
              ),
            ),
             SizedBox(width: 15),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,style: TextStyle(color: AppColors.button,fontSize: 16, fontWeight: FontWeight.bold,),
                  ),
                  SizedBox(height: 6),
                  Text(
                    description,
                    style: TextStyle(
                      color:AppColors.heading,
                      fontSize: 12,fontWeight: FontWeight.bold,
                    ),
                  ),
                   SizedBox(height: 8),
                  Text(
                    'Explore Path  →',
                    style: TextStyle(
                      color:AppColors.heading,
                      fontSize: 15,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
      
                ],
              ),
            ),
      
          ],
        ),
      ),
    );
  }
  //--------------------------------------curated lerning paths inside
  Widget _learningPathPopup({
  required String title,
  required String subtitle,
  required List<Map<String, String>> steps,
}) {
  return Container(
    constraints: BoxConstraints(
      maxHeight: MediaQuery.of(context).size.height * 0.85,
    ),
    decoration: BoxDecoration(borderRadius: BorderRadius.vertical( top: Radius.circular(25),
      ),color: AppColors.cardBackground,border: Border.all(color: AppColors.primary)
    ),
    child: SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text( title,
                style: TextStyle(color:AppColors.button,fontSize: 20,fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              IconButton(
                onPressed: () {
                  Navigator.pop(context);
                },
                icon:Icon(Icons.close,color:AppColors.heading,),),
            ],
          ),
           SizedBox(height: 8),
          Text(subtitle,style: TextStyle(color:AppColors.primary,
              fontSize: 14,height: 1.5,fontWeight: FontWeight.bold
            ),
          ),
           SizedBox(height: 25),
          // Steps
          ...List.generate(
            steps.length,
            (index) {
              return Container(
                margin: const EdgeInsets.only(bottom: 12),
                padding: const EdgeInsets.all(15),
                decoration: BoxDecoration(
                  color:AppColors.cardBackground,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(
                    color:AppColors.primary,width: 1.5
                  ),
                ),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      height: 32,
                      width: 32,
                      decoration: BoxDecoration(
                        color:AppColors.primary,
                        shape: BoxShape.circle,
                      ),
                      child: Center(
                        child: Text(
                          '${index + 1}',
                          style: TextStyle(
                            color:AppColors.cardBackground,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),

                     SizedBox(width: 12),

                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            steps[index]['title']!,
                            style: const TextStyle(
                              color:AppColors.button,
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),

                           SizedBox(height: 8),

                          Text(
                            steps[index]['description']!,
                            style: const TextStyle(
                              color:AppColors.primary,
                              fontSize: 15,
                              height: 1.5,
                            ),
                          ),

                        ],
                      ),
                    ),

                  ],
                ),
              );
            },
          ),

           SizedBox(height: 10),

        ],
      ),
    ),
  );
}
//-----------------------------------Fetured resource (article)
Widget _moreWaysPopup({
  required String title,
  required String subtitle,
  required List<Map<String, String>> steps,
}) {
  return Container(
    constraints: BoxConstraints(
      maxHeight: MediaQuery.of(context).size.height * 0.85,
    ),

    decoration: BoxDecoration(
      color: AppColors.cardBackground,border: Border.all(color: AppColors.primary,width: 2),
      borderRadius: BorderRadius.vertical(top: Radius.circular(25),
      ),
    ),
    child: SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  title,
                  style: const TextStyle(
                    color:AppColors.heading,
                    fontSize: 23,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),

              IconButton(
                onPressed: () {
                  Navigator.pop(context);
                },
                icon: Icon(
                  Icons.close,
                  color:AppColors.primary,
                ),
              ),
            ],
          ),

           SizedBox(height: 8),
          Text(
            subtitle,
            style:TextStyle(
              color:AppColors.primary,
              fontSize: 14,
              height: 1.5,
            ),
          ),

          SizedBox(height: 25),

          // Tips
          ...List.generate(
            steps.length,
            (index) {
              return Container(
                margin: const EdgeInsets.only(bottom: 12),
                padding: const EdgeInsets.all(15),

                decoration: BoxDecoration(
                  color: AppColors.cardBackground,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(
                    color:AppColors.primary,width: 1.5
                  ),
                ),

                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      height: 32,
                      width: 32,
                      decoration: BoxDecoration(
                        color:AppColors.primary,
                        shape: BoxShape.circle,
                      ),
                      child: Center(
                        child: Text(
                          steps[index]['number']!,
                          style: const TextStyle(
                            color:AppColors.cardBackground,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),

                     SizedBox(width: 12),

                    
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            steps[index]['title']!,
                            style: const TextStyle(
                              color:AppColors.heading,
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                          ),

                         SizedBox(height: 8),

                          Text(
                            steps[index]['description']!,
                            style: const TextStyle(
                              color:Colors.grey,
                              fontSize: 14,
                              height: 1.5,
                            ),
                          ),

                        ],
                      ),
                    ),

                  ],
                ),
              );
            },
          ),

          const SizedBox(height: 10),
        ],
      ),
    ),
  );
}
}
